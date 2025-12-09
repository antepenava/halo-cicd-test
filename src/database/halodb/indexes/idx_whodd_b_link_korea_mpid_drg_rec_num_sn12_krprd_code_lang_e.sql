create index halodb.idx_whodd_b_link_korea_mpid_drg_rec_num_sn12_krprd_code_lang_e on
    halodb.whodd_b_link_korea_mpid (
        drug_record_number,
        seq_num1,
        seq_num2,
        kr_std_prod_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"2899b53cfdd58c4644c69f5945b0da95c6930f9a","type":"INDEX","name":"IDX_WHODD_B_LINK_KOREA_MPID_DRG_REC_NUM_SN12_KRPRD_CODE_LANG_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_WHODD_B_LINK_KOREA_MPID_DRG_REC_NUM_SN12_KRPRD_CODE_LANG_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>WHODD_B_LINK_KOREA_MPID</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DRUG_RECORD_NUMBER</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SEQ_NUM1</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>SEQ_NUM2</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>KR_STD_PROD_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}