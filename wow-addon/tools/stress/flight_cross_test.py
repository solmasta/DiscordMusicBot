"""Simulated test (0.9.65): a flight from one of Forever's own areas, which the game puts on a
continent of its own, to Swamp of Sorrows on the Eastern Kingdoms. 0.9.64 and older only said
"Different continent" and never planned that flight. Mock client only."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import team_harness as tt

def scenario(withContinent):
    T = tt.Team(["Alice"], levels={"Alice": 42}); check = T.check
    L = T.clients["Alice"][0]
    L.execute("""
    Enum.FlightPathState = { Current = 0, Reachable = 1, Unreachable = 2 }
    Enum.FlightPathFaction = { Neutral = 0, Horde = 1, Alliance = 2 }
    Enum.UIMapType = { Cosmic = 0, World = 1, Continent = 2, Zone = 3 }
    -- a Forever area on its own (as the game sees it)
    MOCK.maps[2700] = { name = "Forever Lands", parentMapID = 947, mapType = 2, inst = 2000, x0 = 0, y0 = 0, w = 4000, h = 4000 }
    MOCK.maps[2701] = { name = "Elven Woods", parentMapID = %s, mapType = 3, inst = 2000, x0 = 1000, y0 = 1000, w = 2000, h = 2000 }
    MOCK.player.map, MOCK.player.x, MOCK.player.y = 2701, 0.40, 0.40
    local here = %d
    function C_TaxiMap.GetAllTaxiNodes(c)
        if c == here then
            return { { nodeID = 900, name = "Elven Post, Elven Woods", state = 0, faction = 0, position = { x = 0.5, y = 0.5 } } }
        elseif c == 1415 then
            return { { nodeID = 56, name = "Stonard, Swamp of Sorrows", state = 1, faction = 1, position = { x = 0.55, y = 0.70 } },
                     { nodeID = 11, name = "Undercity, Tirisfal", state = 1, faction = 1, position = { x = 0.43, y = 0.33 } },
                     { nodeID = 12, name = "Southshore, Hillsbrad", state = 1, faction = 2, position = { x = 0.48, y = 0.5 } } }
        end
        return {}
    end
    """ % ("2700" if withContinent else "0", 2700 if withContinent else 2701))
    tag = " (area has its own continent)" if withContinent else " (area with no continent above it)"
    L.execute("""local z = MOCK.maps[1435]
        local sx, sy = (z.x0 + 0.5 * z.w) / 40000, (z.y0 + 0.65 * z.h) / 40000
        STONARD = { sx, sy }
        local old = C_TaxiMap.GetAllTaxiNodes
        function C_TaxiMap.GetAllTaxiNodes(c)
            local t = old(c)
            if c == 1415 then t[1].position = { x = sx, y = sy }; t[2].position = { x = 0.95, y = 0.95 } end
            return t
        end""")
    L.execute("MOCK.event('TAXIMAP_OPENED')")
    # a map pin in Swamp of Sorrows
    L.execute("FQ_SetActive({ map = 1435, x = 0.45, y = 0.55, title = 'Map pin' }); MOCK.advance(1)")
    label = L.execute("""local wp = { map = 1435, x = 0.45, y = 0.55, title = 'Map pin' }
        local t, label = FQ_SteerTarget(wp) return label""")
    check(label == "Flight master: Elven Post, Elven Woods", "arrow goes to the flight master first%s: %s" % (tag, label))
    txt = L.execute("return FQ_FlightText({ map = 1435, x = 0.45, y = 0.55 }) or ''")
    check("fly to Stonard, Swamp of Sorrows" in txt, "flight plan says fly to Stonard%s: %r" % (tag, txt[:90]))
    check("Southshore" not in txt, "the other faction's flight paths aren't used")
    arrow = L.execute("return ForeverQuestingArrow.title:GetText()")
    check("Flight master" in str(arrow), "the arrow itself shows the flight master: %s" % arrow)
    # landed in Swamp of Sorrows: straight to the pin
    L.execute("MOCK.player.map, MOCK.player.x, MOCK.player.y = 1435, 0.5, 0.65; MOCK.advance(3)")
    t2 = L.execute("""local wp = { map = 1435, x = 0.45, y = 0.55 } local t, label = FQ_SteerTarget(wp) return (label or 'direct')""")
    check(t2 == "direct", "after landing, the arrow points straight at the pin (%s)" % t2)
    T.finish(exit=False)
    return T.ok

ok = scenario(True) and scenario(False)
print("ALL PASS" if ok else "SOME FAILED")
sys.exit(0 if ok else 1)
