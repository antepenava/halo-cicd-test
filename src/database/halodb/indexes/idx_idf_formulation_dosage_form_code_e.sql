create index halodb.idx_idf_formulation_dosage_form_code_e on
    halodb.idf_formulation (
        dosage_form_code,
        entity_id
    );


-- sqlcl_snapshot {"hash":"88cf7ab92c94e98b7300545789545ee080346251","type":"INDEX","name":"IDX_IDF_FORMULATION_DOSAGE_FORM_CODE_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_FORMULATION_DOSAGE_FORM_CODE_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_FORMULATION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DOSAGE_FORM_CODE</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}