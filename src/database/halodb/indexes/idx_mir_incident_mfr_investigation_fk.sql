create index halodb.idx_mir_incident_mfr_investigation_fk on
    halodb.mir_incident (
        mir_mfr_investigation_id
    );


-- sqlcl_snapshot {"hash":"49e0078b27bd215b7b9a1a660987e9db257cbc9a","type":"INDEX","name":"IDX_MIR_INCIDENT_MFR_INVESTIGATION_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_INCIDENT_MFR_INVESTIGATION_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_INCIDENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_MFR_INVESTIGATION_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}