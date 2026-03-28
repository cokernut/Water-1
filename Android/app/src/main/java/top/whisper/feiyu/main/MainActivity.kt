package top.whisper.feiyu.main

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.viewModels
import androidx.compose.foundation.layout.*
import androidx.compose.material.*
import androidx.compose.runtime.*
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import top.whisper.feiyu.ui.theme.FeiYuTheme

class MainActivity : ComponentActivity() {
    private val viewModel: MainViewModel by viewModels()
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContent {
            FeiYuTheme {
                // A surface container using the 'background' color from the theme
                Surface(modifier = Modifier.fillMaxSize(), color = MaterialTheme.colors.background) {
                    MainView({viewModel.setUserId(it)}, {viewModel.connect()}, {viewModel.disconnect()})
                }
            }
        }
    }
}

@Composable
fun MainView(onValueChange: (String) -> Unit, connect: () -> Unit, disconnect: ()-> Unit) {
    var text by remember { mutableStateOf("") }
    Column(modifier = Modifier
        .fillMaxSize()
        .wrapContentSize(Alignment.Center)) {

        Row {
            Text(text = "用户ID：")
            TextField(modifier = Modifier.size(140.dp, 50.dp), value = text, onValueChange = {
                text = it
                onValueChange(it)
            })
        }
        Button(enabled = true, onClick = connect,) {
            Text(text = "连接")
        }
        Button(enabled = true, onClick = disconnect,) {
            Text(text = "断开连接")
        }
    }
}


@Preview(showBackground = true)
@Composable
fun DefaultPreview() {
    FeiYuTheme {
        MainView({},{},{})
    }
}