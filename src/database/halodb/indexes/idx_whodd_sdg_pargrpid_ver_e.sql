create index halodb.idx_whodd_sdg_pargrpid_ver_e on
    halodb.whodd_sdg (
        parent_group_id,
        whodd_sdg_version_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"50a4d3066621aa08e5832143147afdc667696844","type":"INDEX","name":"IDX_WHODD_SDG_PARGRPID_VER_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_SDG_PARGRPID_VER_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_SDG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PARENT_GROUP_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>WHODD_SDG_VERSION_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}