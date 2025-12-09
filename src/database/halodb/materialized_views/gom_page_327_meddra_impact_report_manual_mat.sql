create materialized view halodb.gom_page_327_meddra_impact_report_manual_mat build immediate using index
    refresh force
    on demand
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    select
        *
    from
        halo.gom_page_327_meddra_impact_report_manual;


-- sqlcl_snapshot {"hash":"3cfc3cf7353cda9d0ba7a1dd306282948c4e50f9","type":"MATERIALIZED_VIEW","name":"GOM_PAGE_327_MEDDRA_IMPACT_REPORT_MANUAL_MAT","schemaName":"HALODB","sxml":"\n  <MATERIALIZED_VIEW xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>GOM_PAGE_327_MEDDRA_IMPACT_REPORT_MANUAL_MAT</NAME>\n   <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n   <PHYSICAL_PROPERTIES>\n      <HEAP_TABLE></HEAP_TABLE>\n   </PHYSICAL_PROPERTIES>\n   <BUILD>IMMEDIATE</BUILD>\n   <REFRESH>\n      <LOCAL_ROLLBACK_SEGMENT>\n         <DEFAULT></DEFAULT>\n      </LOCAL_ROLLBACK_SEGMENT>\n      <CONSTRAINTS>ENFORCED</CONSTRAINTS>\n   </REFRESH>\n   \n</MATERIALIZED_VIEW>"}