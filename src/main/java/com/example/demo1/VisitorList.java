package com.example.demo1;

import java.util.*;
public class VisitorList {
    private List<String> names = new ArrayList<>();
    public List<String> getNames(){ return names; }
    public void add(String n){ names.add(n); }
}
