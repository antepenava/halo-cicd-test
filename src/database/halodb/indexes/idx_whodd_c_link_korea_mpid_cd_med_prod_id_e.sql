create index halodb.idx_whodd_c_link_korea_mpid_cd_med_prod_id_e on
    halodb.whodd_c_link_korea_mpid_cd (
        med_prod_id,
        entity_id
    );


-- sqlcl_snapshot {"hash":"262a03030ada5999c79a8f27d363bee3c2cf056c","type":"INDEX","name":"IDX_WHODD_C_LINK_KOREA_MPID_CD_MED_PROD_ID_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_C_LINK_KOREA_MPID_CD_MED_PROD_ID_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_C_LINK_KOREA_MPID_CD</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MED_PROD_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}