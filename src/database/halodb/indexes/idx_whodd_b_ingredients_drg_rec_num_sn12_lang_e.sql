create index halodb.idx_whodd_b_ingredients_drg_rec_num_sn12_lang_e on
    halodb.whodd_b_ingredients (
        drug_record_number,
        seq_num1,
        seq_num2,
        language_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"aaa1e2ab4a9416aacc7f326d977732462edb1d11","type":"INDEX","name":"IDX_WHODD_B_INGREDIENTS_DRG_REC_NUM_SN12_LANG_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_INGREDIENTS_DRG_REC_NUM_SN12_LANG_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_INGREDIENTS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_RECORD_NUMBER</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SEQ_NUM1</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SEQ_NUM2</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}