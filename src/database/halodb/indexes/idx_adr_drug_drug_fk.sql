create index halodb.idx_adr_drug_drug_fk on
    halodb.gom_e2br3_g_k_4_r (
        product_id
    );


-- sqlcl_snapshot {"hash":"2bc8061797311f67cb5a1535de6a259f9d6b1240","type":"INDEX","name":"IDX_ADR_DRUG_DRUG_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_DRUG_DRUG_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_G_K_4_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRODUCT_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}