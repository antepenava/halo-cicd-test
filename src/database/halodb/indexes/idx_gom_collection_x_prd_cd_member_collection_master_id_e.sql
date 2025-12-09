create index halodb.idx_gom_collection_x_prd_cd_member_collection_master_id_e on
    halodb.gom_collection_x_prd (
        member_collection_master_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"4bdf5bfaffd5a574cbe74afc0bde4f6ca4b97bc5","type":"INDEX","name":"IDX_GOM_COLLECTION_X_PRD_CD_MEMBER_COLLECTION_MASTER_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_COLLECTION_X_PRD_CD_MEMBER_COLLECTION_MASTER_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_COLLECTION_X_PRD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MEMBER_COLLECTION_MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}