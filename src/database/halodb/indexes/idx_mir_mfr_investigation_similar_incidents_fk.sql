create index halodb.idx_mir_mfr_investigation_similar_incidents_fk on
    halodb.mir_mfr_investigation (
        mir_similar_incidents_id
    );


-- sqlcl_snapshot {"hash":"5925bda2d2854217eb1595fc06b62baec6d1d7be","type":"INDEX","name":"IDX_MIR_MFR_INVESTIGATION_SIMILAR_INCIDENTS_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MIR_MFR_INVESTIGATION_SIMILAR_INCIDENTS_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_MFR_INVESTIGATION</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_SIMILAR_INCIDENTS_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}