// Generated Code Do Not Modify
// package org.allbinary.graph

public class GraphE : JObject {
    private static GraphE? e;
    private static bool staticSet_e = false;
    private static GraphE staticGet_e() {
        if (!GraphE.staticSet_e) {
            GraphE.staticSet_e = true;
            GraphE.e = new GraphE();
        }
        return GraphE.e;
    }

    public GraphE() {
        base();
    }
    

    public virtual GraphE newInstance() {
        return GraphE.staticGet_e();
    }
}

