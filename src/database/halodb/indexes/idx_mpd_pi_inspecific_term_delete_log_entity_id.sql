create index halodb.idx_mpd_pi_inspecific_term_delete_log_entity_id on
    halodb.mpd_pi_inspecific_term_delete_log (
        entity_id
    );


-- sqlcl_snapshot {"hash":"977f0b447a51baf6a4e83af90c356d29dd95717c","type":"INDEX","name":"IDX_MPD_PI_INSPECIFIC_TERM_DELETE_LOG_ENTITY_ID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_PI_INSPECIFIC_TERM_DELETE_LOG_ENTITY_ID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_PI_INSPECIFIC_TERM_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>ENTITY_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}