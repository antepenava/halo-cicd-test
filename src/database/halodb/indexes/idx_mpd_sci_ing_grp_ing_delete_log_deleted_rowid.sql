create index halodb.idx_mpd_sci_ing_grp_ing_delete_log_deleted_rowid on
    halodb.mpd_sci_ing_grp_ing_delete_log (
        deleted_rowid
    );


-- sqlcl_snapshot {"hash":"199943467359c4c2795ca5111c77d530c9a64e2a","type":"INDEX","name":"IDX_MPD_SCI_ING_GRP_ING_DELETE_LOG_DELETED_ROWID","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SCI_ING_GRP_ING_DELETE_LOG_DELETED_ROWID</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SCI_ING_GRP_ING_DELETE_LOG</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>DELETED_ROWID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}