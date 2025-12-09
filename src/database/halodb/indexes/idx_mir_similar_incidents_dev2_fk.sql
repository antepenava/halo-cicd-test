create index halodb.idx_mir_similar_incidents_dev2_fk on
    halodb.mir_similar_incidents (
        mir_time_period_n1_sid_id
    );


-- sqlcl_snapshot {"hash":"ba2a4357717756a162c2c0b612c4cc379bcccead","type":"INDEX","name":"IDX_MIR_SIMILAR_INCIDENTS_DEV2_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_SIMILAR_INCIDENTS_DEV2_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_SIMILAR_INCIDENTS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_TIME_PERIOD_N1_SID_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}