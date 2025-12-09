create index halodb.idx_adr_drug_fda19_drug_fk on
    halodb.gom_e2bfda_b_4_k_20_fda_19_r (
        product_id
    );


-- sqlcl_snapshot {"hash":"5345e1032961119c204ccd0f45b217eaa62dde9c","type":"INDEX","name":"IDX_ADR_DRUG_FDA19_DRUG_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_DRUG_FDA19_DRUG_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BFDA_B_4_K_20_FDA_19_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRODUCT_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}