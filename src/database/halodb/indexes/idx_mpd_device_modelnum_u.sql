create index halodb.idx_mpd_device_modelnum_u on
    halodb.mpd_device ( upper(model_num) );


-- sqlcl_snapshot {"hash":"047c69f15f068fd318c21179e1935481bbe25868","type":"INDEX","name":"IDX_MPD_DEVICE_MODELNUM_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MPD_DEVICE_MODELNUM_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MPD_DEVICE</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>UPPER(\"MODEL_NUM\")</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}