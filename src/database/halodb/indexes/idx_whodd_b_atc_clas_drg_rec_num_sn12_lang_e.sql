create index halodb.idx_whodd_b_atc_clas_drg_rec_num_sn12_lang_e on
    halodb.whodd_b_atc_classification (
        drug_record_number,
        seq_num1,
        seq_num2,
        atc_code,
        language_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"2d6c226e1bef35059a02d17a77e9d85d57d4b80d","type":"INDEX","name":"IDX_WHODD_B_ATC_CLAS_DRG_REC_NUM_SN12_LANG_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_ATC_CLAS_DRG_REC_NUM_SN12_LANG_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_ATC_CLASSIFICATION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_RECORD_NUMBER</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SEQ_NUM1</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SEQ_NUM2</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ATC_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>LANGUAGE_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}