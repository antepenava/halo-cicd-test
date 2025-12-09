create index halodb.idx_adr_reporter_comments_ak on
    halodb.gom_e2br3_h_5_r (
        master_id,
        revision
    );


-- sqlcl_snapshot {"hash":"0fb97dcd6e636c904e38b71766b507e5ccbc8d9b","type":"INDEX","name":"IDX_ADR_REPORTER_COMMENTS_AK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_ADR_REPORTER_COMMENTS_AK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>GOM_E2BR3_H_5_R</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MASTER_ID</NAME>\n         </COL_LIST_ITEM>\n         <COL_LIST_ITEM>\n            <NAME>REVISION</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}