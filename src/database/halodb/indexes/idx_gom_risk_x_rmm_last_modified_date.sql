create index halodb.idx_gom_risk_x_rmm_last_modified_date on
    halodb.gom_risk_x_rmm (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"43b1a289342b40ca6d9358307a24113bb095acff","type":"INDEX","name":"IDX_GOM_RISK_X_RMM_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_GOM_RISK_X_RMM_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_RISK_X_RMM</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}