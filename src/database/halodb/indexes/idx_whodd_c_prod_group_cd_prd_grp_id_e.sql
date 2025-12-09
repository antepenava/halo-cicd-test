create index halodb.idx_whodd_c_prod_group_cd_prd_grp_id_e on
    halodb.whodd_c_prod_group_cd (
        prd_grp_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"2466d34ad89914d32f0516013eff975982792c27","type":"INDEX","name":"IDX_WHODD_C_PROD_GROUP_CD_PRD_GRP_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_PROD_GROUP_CD_PRD_GRP_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_PROD_GROUP_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRD_GRP_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}