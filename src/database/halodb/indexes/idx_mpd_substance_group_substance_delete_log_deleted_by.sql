create index halodb.idx_mpd_substance_group_substance_delete_log_deleted_by on
    halodb.mpd_substance_group_substance_delete_log (
        deleted_by
    );


-- sqlcl_snapshot {"hash":"90f67016c4e97c5c0a3b3b08b1a663ef196b738c","type":"INDEX","name":"IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG_DELETED_BY","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG_DELETED_BY</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SUBSTANCE_GROUP_SUBSTANCE_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_BY</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}