create index halodb.idx_mir_incident_initial_rep_info_fk on
    halodb.mir_incident (
        mir_initial_reporter_info_id
    );


-- sqlcl_snapshot {"hash":"1845436a417ecf0851b351adab5373a8fbc1f55b","type":"INDEX","name":"IDX_MIR_INCIDENT_INITIAL_REP_INFO_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_INCIDENT_INITIAL_REP_INFO_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_INCIDENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_INITIAL_REPORTER_INFO_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}