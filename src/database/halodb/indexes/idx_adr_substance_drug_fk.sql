create index halodb.idx_adr_substance_drug_fk on
    halodb.gom_e2br3_g_k_2_3_r (
        product_id
    );


-- sqlcl_snapshot {"hash":"eee4041d916654148d55fe456aeabd20dd783f7d","type":"INDEX","name":"IDX_ADR_SUBSTANCE_DRUG_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_SUBSTANCE_DRUG_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_G_K_2_3_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRODUCT_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}