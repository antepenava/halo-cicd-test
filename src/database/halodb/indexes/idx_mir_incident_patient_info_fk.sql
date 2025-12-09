create index halodb.idx_mir_incident_patient_info_fk on
    halodb.mir_incident (
        mir_patient_info_id
    );


-- sqlcl_snapshot {"hash":"9e3818a357535029170663b917184727e015895d","type":"INDEX","name":"IDX_MIR_INCIDENT_PATIENT_INFO_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_INCIDENT_PATIENT_INFO_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_INCIDENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_PATIENT_INFO_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}