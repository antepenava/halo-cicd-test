create index halodb.idx_adr_drug_reaction_fk on
    halodb.gom_e2br3_g_k_9_i (
        product_id
    );


-- sqlcl_snapshot {"hash":"b9d3c7b26636916cba4c104643e8a033a8d412f7","type":"INDEX","name":"IDX_ADR_DRUG_REACTION_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_DRUG_REACTION_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_G_K_9_I</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>PRODUCT_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}