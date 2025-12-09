create index halodb.idx_whodd_b_link_korea_cas_num_lang_e on
    halodb.whodd_b_link_korea_cas (
        cas_num,
        entity_id
    );


-- sqlcl_snapshot {"hash":"454acf48460a0355b4f7f435cfb443c7fcb671a4","type":"INDEX","name":"IDX_WHODD_B_LINK_KOREA_CAS_NUM_LANG_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_LINK_KOREA_CAS_NUM_LANG_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_LINK_KOREA_CAS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>CAS_NUM</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}