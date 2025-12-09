create index halodb.idx_gom_agreement_x_org_last_modified_date on
    halodb.gom_agreement_x_org (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"16f4d3a5ce33d716c1e4b5f99470b783bfc4ed31","type":"INDEX","name":"IDX_GOM_AGREEMENT_X_ORG_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_AGREEMENT_X_ORG_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_AGREEMENT_X_ORG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}