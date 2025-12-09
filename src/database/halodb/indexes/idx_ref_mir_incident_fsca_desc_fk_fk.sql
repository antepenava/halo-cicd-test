create index halodb.idx_ref_mir_incident_fsca_desc_fk_fk on
    halodb.mir_incident (
        mir_fsca_id
    );


-- sqlcl_snapshot {"hash":"84d7ddbed74253915b881a039713769ffe5e31d6","type":"INDEX","name":"IDX_REF_MIR_INCIDENT_FSCA_DESC_FK_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_REF_MIR_INCIDENT_FSCA_DESC_FK_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_INCIDENT</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_FSCA_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}