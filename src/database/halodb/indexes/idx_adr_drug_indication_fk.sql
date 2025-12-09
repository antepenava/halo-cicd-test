create index halodb.idx_adr_drug_indication_fk on
    halodb.gom_e2br3_g_k_7_r (
        product_id
    );


-- sqlcl_snapshot {"hash":"82551e013d22b449bea6a1e85175e0924d9ae480","type":"INDEX","name":"IDX_ADR_DRUG_INDICATION_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_DRUG_INDICATION_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_G_K_7_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRODUCT_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}