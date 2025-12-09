create index halodb.idx_mpd_sp_ing_substance_id_fk on
    halodb.mpd_sp_ing (
        mpd_substance_id
    );


-- sqlcl_snapshot {"hash":"198a61f4afbe42dd433f6c11c77fd22b4245943f","type":"INDEX","name":"IDX_MPD_SP_ING_SUBSTANCE_ID_FK","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_SP_ING_SUBSTANCE_ID_FK</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_SP_ING</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>MPD_SUBSTANCE_ID</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}