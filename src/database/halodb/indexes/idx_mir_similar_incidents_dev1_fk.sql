create index halodb.idx_mir_similar_incidents_dev1_fk on
    halodb.mir_similar_incidents (
        mir_time_period_sid_id
    );


-- sqlcl_snapshot {"hash":"7636eb159723ce65305fc562710d648de863e35a","type":"INDEX","name":"IDX_MIR_SIMILAR_INCIDENTS_DEV1_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_SIMILAR_INCIDENTS_DEV1_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_SIMILAR_INCIDENTS</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_TIME_PERIOD_SID_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}