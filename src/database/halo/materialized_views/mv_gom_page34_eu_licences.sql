create materialized view halo.mv_gom_page34_eu_licences (
    productfamily_id,
    license_no,
    regions,
    child_id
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
            child_char255_10 productfamily_id,
            child_char255_2  license_no,
            vt.regions,
            child_id
        from
            gom_process_child       licenses
            left join view_master_territories vt on vt.master_id = licenses.child_id
                                                    and vt.revision = licenses.child_revision
        where
                licenses.page_id = 34
            and licenses.child_current_revision = 1
            and licenses.child_id in (
                select
                    master_id
                from
                    gom_process_master
                where
                        nvl(master_deactivated, 0) = 0
                    and current_revision = 1
                    and master_wf_id = 801
            )
    )
    (
        select
            productfamily_id,
            lic license_no,
            regions,
            child_id
        from
            t,
            xmltable ( '/root/e/text()'
                    passing xmltype('<root><e>'
                                    || replace(
                        replace(t.license_no, ',', ';'),
                        ';',
                        '</e><e>'
                    ) || '</e></root>')
                columns
                    lic varchar2(255) path '/'
            )
    );


-- sqlcl_snapshot {"hash":"9be9a3b5a6d17a8ed1107733cb84f25c2946e5a0","type":"MATERIALIZED_VIEW","name":"MV_GOM_PAGE34_EU_LICENCES","schemaName":"HALO","sxml":"\n  <MATERIALIZED_VIEW xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALO</SCHEMA>\n   <NAME>MV_GOM_PAGE34_EU_LICENCES</NAME>\n   <COL_LIST>\n      <COL_LIST_ITEM>\n         <NAME>PRODUCTFAMILY_ID</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>LICENSE_NO</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>REGIONS</NAME>\n      </COL_LIST_ITEM>\n      <COL_LIST_ITEM>\n         <NAME>CHILD_ID</NAME>\n      </COL_LIST_ITEM>\n   </COL_LIST>\n   <DEFAULT_COLLATION>USING_NLS_COMP</DEFAULT_COLLATION>\n   <PHYSICAL_PROPERTIES>\n      <HEAP_TABLE></HEAP_TABLE>\n   </PHYSICAL_PROPERTIES>\n   <PARALLEL>AUTOMATIC</PARALLEL>\n   <BUILD>IMMEDIATE</BUILD>\n   <REFRESH>\n      <LOCAL_ROLLBACK_SEGMENT>\n         <DEFAULT></DEFAULT>\n      </LOCAL_ROLLBACK_SEGMENT>\n      <CONSTRAINTS>ENFORCED</CONSTRAINTS>\n   </REFRESH>\n   \n</MATERIALIZED_VIEW>"}