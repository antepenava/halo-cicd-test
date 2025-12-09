create index halodb.idx_mpd_sci_ing_grp_ing_delete_log_deleted_timestamp on
    halodb.mpd_sci_ing_grp_ing_delete_log (
        deleted_timestamp
    );


-- sqlcl_snapshot {"hash":"d32f075963b09e1c4f44d7400ac585cb6767b972","type":"INDEX","name":"IDX_MPD_SCI_ING_GRP_ING_DELETE_LOG_DELETED_TIMESTAMP","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SCI_ING_GRP_ING_DELETE_LOG_DELETED_TIMESTAMP</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SCI_ING_GRP_ING_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_TIMESTAMP</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}