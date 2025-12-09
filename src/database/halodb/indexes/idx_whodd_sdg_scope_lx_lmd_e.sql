create index halodb.idx_whodd_sdg_scope_lx_lmd_e on
    halodb.whodd_sdg_scope_lx (
        last_modified_date,
        entity_id
    );


-- sqlcl_snapshot {"hash":"1b8ba321838bd9e12322adca61c175d758cd30a2","type":"INDEX","name":"IDX_WHODD_SDG_SCOPE_LX_LMD_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_SDG_SCOPE_LX_LMD_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_SDG_SCOPE_LX</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}