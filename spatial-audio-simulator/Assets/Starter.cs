using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.SceneManagement;
using UnityEngine.UI;

public class Starter : MonoBehaviour
{

    public InputField idText;
    public bool startOnClick = true;

    public void LetsGo()
    {
        // First stick in those params
        Debug.Log(TestParameters.ToStringPlease());
        if (idText.text != "" && startOnClick) {
            gameObject.GetComponentInChildren<Text>().text = "Loading...";
            SceneManager.LoadScene (SceneManager.GetActiveScene().buildIndex + 1); 
        }
    }
}
