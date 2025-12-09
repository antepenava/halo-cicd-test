create index halodb.idx_tmp_hash_vocab_entity_id on
    halodb.tmp_hash_vocab (
        entity_id
    );


-- sqlcl_snapshot {"hash":"4746de891ec5a941786a672bfe5f777d7e32841f","type":"INDEX","name":"IDX_TMP_HASH_VOCAB_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_TMP_HASH_VOCAB_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>TMP_HASH_VOCAB</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}