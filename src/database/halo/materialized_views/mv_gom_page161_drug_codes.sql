create materialized view halo.mv_gom_page161_drug_codes (
    drugcode,
    child_id,
    child_revision
)
    parallel
build immediate using index
    refresh force
    on demand
    using enforced constraints
    disable on query computation
    disable query rewrite
as
    with t as (
        select
            child_char4000_3 str,
            child_id,
            child_revision
        from
            gom_process_child
        where
                page_id = 161
            and child_current_revision = 1
            and child_id in (
                select
                    master_id
                from
                    gom_process_master
                where
                        nvl(master_deactivated, 0) = 0
                    and current_revision = 1
            )
    )  
         -- Check if the drug code appears in a license record  
    (
        select
            drugcode,
            child_id,
            child_revision
        from
            t,
            xmltable ( '/root/e/text()'
                    passing xmltype('<root><e>'
                                    || replace(
                        replace(t.str, ',', ';'),
                        ';',
                        '</e><e>'
                    ) || '</e></root>')
                columns
                    drugcode varchar2(255) path '/'
            )
    );


-- sqlcl_snapshot {"hash":"d49e4c4eb5f16a646f4ffbbbd0b1dfa30b53bb10","type":"MATERIALIZED_VIEW","name":"MV_GOM_PAGE161_DRUG_CODES","schemaName":"HALO","sxml":"\n  <MATERIALIZED_VIEW xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALO</SCHEMA>\n   <NAME>MV_GOM_PAGE161_DRUG_CODES</NAME>\n   <COL_LIST>\n      <COL_LIST_ITEM>\n         <NAME>DRUGCODE</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>CHILD_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>CHILD_REVISION</NAME>\n      </COL_LIST_ITEM>\n   </COL_LIST>\n   <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n   <PHYSICAL_PROPERTIES>\n      <HEAP_TABLE></HEAP_TABLE>\n   </PHYSICAL_PROPERTIES>\n   <PARALLEL>AUTOMATIC</PARALLEL>\n   <BUILD>IMMEDIATE</BUILD>\n   <REFRESH>\n      <LOCAL_ROLLBACK_SEGMENT>\n         <DEFAULT></DEFAULT>\n      </LOCAL_ROLLBACK_SEGMENT>\n      <CONSTRAINTS>ENFORCED</CONSTRAINTS>\n   </REFRESH>\n   \n</MATERIALIZED_VIEW>"}