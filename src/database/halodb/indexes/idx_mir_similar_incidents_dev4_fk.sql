create index halodb.idx_mir_similar_incidents_dev4_fk on
    halodb.mir_similar_incidents (
        mir_time_period_n3_sid_id
    );


-- sqlcl_snapshot {"hash":"40e3538377d6b80a50b2270cf533fa0a64a3ef16","type":"INDEX","name":"IDX_MIR_SIMILAR_INCIDENTS_DEV4_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_SIMILAR_INCIDENTS_DEV4_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_SIMILAR_INCIDENTS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_TIME_PERIOD_N3_SID_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}