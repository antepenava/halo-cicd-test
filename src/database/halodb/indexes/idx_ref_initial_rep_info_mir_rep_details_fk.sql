create index halodb.idx_ref_initial_rep_info_mir_rep_details_fk on
    halodb.mir_initial_reporter_info (
        mir_reporter_details_id
    );


-- sqlcl_snapshot {"hash":"61c6adef35d04508613ca8de3004b34aa562819d","type":"INDEX","name":"IDX_REF_INITIAL_REP_INFO_MIR_REP_DETAILS_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_REF_INITIAL_REP_INFO_MIR_REP_DETAILS_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MIR_INITIAL_REPORTER_INFO</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MIR_REPORTER_DETAILS_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}