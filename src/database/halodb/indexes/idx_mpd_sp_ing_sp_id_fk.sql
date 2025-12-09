create index halodb.idx_mpd_sp_ing_sp_id_fk on
    halodb.mpd_sp_ing (
        mpd_sp_id
    );


-- sqlcl_snapshot {"hash":"557a695a56ad73b0c72bbdc60b63512c8049f843","type":"INDEX","name":"IDX_MPD_SP_ING_SP_ID_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_ING_SP_ID_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP_ING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SP_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}