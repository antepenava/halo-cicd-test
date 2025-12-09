create index halodb.idx_gmdn_ct_parent_id on
    halodb.gmdn_ct_hierarchy (
        gmdn_parent_id
    );


-- sqlcl_snapshot {"hash":"21efaa2d68c7b7f53699103ceec2263d6b8dd7a3","type":"INDEX","name":"IDX_GMDN_CT_PARENT_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GMDN_CT_PARENT_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GMDN_CT_HIERARCHY</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>GMDN_PARENT_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}