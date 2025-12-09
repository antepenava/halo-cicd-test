create index halodb.idx_adr_drug_additional_drug_fk on
    halodb.gom_e2br3_g_k_10_r (
        product_id
    );


-- sqlcl_snapshot {"hash":"e041e7ba08401bb44063432ffd62efb526e424fe","type":"INDEX","name":"IDX_ADR_DRUG_ADDITIONAL_DRUG_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_DRUG_ADDITIONAL_DRUG_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_G_K_10_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRODUCT_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}