create materialized view halo.gom_page_327_meddra_impact_report_mat build immediate using index
    refresh force
    on demand
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    select
        *
    from
        gom_page_327_meddra_impact_report;


-- sqlcl_snapshot {"hash":"3449548ba6ccef5b469bb3b7585c552a2ba78cb8","type":"MATERIALIZED_VIEW","name":"GOM_PAGE_327_MEDDRA_IMPACT_REPORT_MAT","schemaName":"HALO","sxml":"\n  <MATERIALIZED_VIEW xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALO</SCHEMA>\n   <NAME>GOM_PAGE_327_MEDDRA_IMPACT_REPORT_MAT</NAME>\n   <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n   <PHYSICAL_PROPERTIES>\n      <HEAP_TABLE></HEAP_TABLE>\n   </PHYSICAL_PROPERTIES>\n   <BUILD>IMMEDIATE</BUILD>\n   <REFRESH>\n      <LOCAL_ROLLBACK_SEGMENT>\n         <DEFAULT></DEFAULT>\n      </LOCAL_ROLLBACK_SEGMENT>\n      <CONSTRAINTS>ENFORCED</CONSTRAINTS>\n   </REFRESH>\n   \n</MATERIALIZED_VIEW>"}