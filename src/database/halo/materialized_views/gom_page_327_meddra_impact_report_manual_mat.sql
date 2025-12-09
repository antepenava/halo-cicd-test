create materialized view halo.gom_page_327_meddra_impact_report_manual_mat build immediate using index
    refresh force
    on demand
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    select
        *
    from
        gom_page_327_meddra_impact_report_manual;


-- sqlcl_snapshot {"hash":"c32185184be2ce612e3d6ea46286583e3451bbb5","type":"MATERIALIZED_VIEW","name":"GOM_PAGE_327_MEDDRA_IMPACT_REPORT_MANUAL_MAT","schemaName":"HALO","sxml":"\n  <MATERIALIZED_VIEW xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALO</SCHEMA>\n   <NAME>GOM_PAGE_327_MEDDRA_IMPACT_REPORT_MANUAL_MAT</NAME>\n   <COL_LIST>\n     <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n   <PHYSICAL_PROPERTIES>\n      <HEAP_TABLE></HEAP_TABLE>\n   </PHYSICAL_PROPERTIES>\n   <BUILD>IMMEDIATE</BUILD>\n   <REFRESH>\n      <LOCAL_ROLLBACK_SEGMENT>\n         <DEFAULT></DEFAULT>\n      </LOCAL_ROLLBACK_SEGMENT>\n      <CONSTRAINTS>ENFORCED</CONSTRAINTS>\n   </REFRESH>\n   \n</MATERIALIZED_VIEW>"}