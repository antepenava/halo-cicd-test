create index halodb.idx_mpd_sp_link_mp_pp_delete_log_deleted_rowid on
    halodb.mpd_sp_link_mp_pp_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"8f46ddda69763be9d3d837dbe993cb9648806f3d","type":"INDEX","name":"IDX_MPD_SP_LINK_MP_PP_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_LINK_MP_PP_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP_LINK_MP_PP_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}