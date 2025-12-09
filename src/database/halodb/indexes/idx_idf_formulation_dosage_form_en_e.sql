create index halodb.idx_idf_formulation_dosage_form_en_e on
    halodb.idf_formulation (
        dosage_form_en,
        entity_id
    );


-- sqlcl_snapshot {"hash":"f07f6486acfe77fff4d802427c28ed75d104fdd1","type":"INDEX","name":"IDX_IDF_FORMULATION_DOSAGE_FORM_EN_E","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_IDF_FORMULATION_DOSAGE_FORM_EN_E</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>IDF_FORMULATION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DOSAGE_FORM_EN</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}