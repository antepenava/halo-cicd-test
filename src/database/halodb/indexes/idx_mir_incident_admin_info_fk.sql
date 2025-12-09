create index halodb.idx_mir_incident_admin_info_fk on
    halodb.mir_incident (
        mir_admin_info_id
    );


-- sqlcl_snapshot {"hash":"ba07437a2d82f69ddfbfef646ee3032631a06fd7","type":"INDEX","name":"IDX_MIR_INCIDENT_ADMIN_INFO_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_INCIDENT_ADMIN_INFO_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_INCIDENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_ADMIN_INFO_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}