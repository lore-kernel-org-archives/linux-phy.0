Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31EC560A2610
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 14:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=R5jkLR+H;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gWoJf+Vk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SIFrLUlZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5y6QJk06jIXelm0ycl1NGCo6GE2u/tralJieBFV5e58=; b=R5jkLR+HviTDra8ewUTlmtoATx
	S6W5zuldqKhqNF5WSs5eXY+ihu6WTRYaXZa3MZXYarbUKkSm+NFQI3EYjiHJl4Mmf06pV63ceCXcF
	UNuj8Y0ETHKHowErkGsIWbFGv17KDzHNEczlI8KG7I1aoDRi0WKBMx62UCDIDv6p9l704NjpbAlnH
	7oRPBi22nTuFjoAByLwVgTWfTTCLWPVeWm0SA/YOsDNYuKWAIG9acYDNAsoSuhOxOOhEuw5uHIFur
	p7GG+KH9uIq+xRgsuM+3FPFtNTuIAgd12Ndzq4Ulb45Njze7hQb4cVuv4x1EuYkq06pVIBD5jLRCy
	tHyt6l9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdzg-00000008FQ7-3xpa;
	Mon, 21 Dec 2026 14:04:04 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdze-00000008FOF-2fnX
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 14:04:04 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVLSW1036905
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 14:04:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=; b=gWoJf+VkLJe7140M
	8KSJf0Tw6CKd4+/ajsln+5qqEm8Wqn3OITjnpEmjd+1YevQZwCOT416Do0R2f9Vs
	zs61WJmeTCG0Zkat7xte2w6d7r6ooimg5DMhlaANSAzQajbiVWr//wsUfJGFHKcT
	cRQXK0FRwEyNyMWRNc+juqbjsfA6kHWXUX9Kz3UBpVIijIFY4fv5FtsjKfKvi6cC
	Ln2EQV9o1s17koNiO0wM/LRSyk31QTR1rRMNQVNclfs/ZmVqBA0TSku+/a3V0ZRh
	gIpeZQv2fcEGxmxewUY88zCLkXd/sBDK3u0Ti8yzSPM5ywExS98lUkToIQojhtt+
	tvKXdg==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rhecy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 14:04:01 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7dd82e1a896so223687137.1
        for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 06:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861840; x=1798466640; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
        b=SIFrLUlZUwme2zJXqwEzbHhnNEk237tDKmDd93HEJz5jBvChh2EG30NGBMPg3OZdr+
         fwlwCbekzXGgMJgW0cS1Dlxj0BOJAFUr432D2nofSBaHeNKabp+VjbulAt8m1W78n6aT
         S9U4KjxIupj8XYA51fqrHA2tJLzZ1wSdVlATXU3z6++45reba9LxHoob2tcUpGQcUBRF
         9MLNHRYXzWIxh+BNjrGlLmuuzZ4eFjIa1VYBdYGdUZZr/W1eVI2ma89dl57dOHKq7glr
         bZjwywnyPop9Xxqe37pWvljSAHJSBP/ZIk/46Gi5h8UBY/B1s5VASNSuwGyEJ1Bb7fNF
         w1jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861840; x=1798466640;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mJY6ink+p1pSxqTSRAx1Qi2wJUFYniouoe3tU3BVz2c=;
        b=LAuhxsu8xV0WuSbqNSRmoNv6CwJZgr/vpJvU/groVUHQ1osIa2QS38R9ioyJu/raid
         WPCXiija9LEYCIJe9PCuRJE/Ene2jzNbypiI/Kq4YV1NfdiP3psmb7BWfpvio0rayiqe
         fLaefUMrxYIsS8GYL0SUDi4hwHUtJbX9MFJxvgAVzSPiIl8NZVpKrrhe26+LRUeU0Ubx
         l2IeV9WG59VcLtQwCPZZxG6Uvut3E3tHatdrB1Jxj152NHss/lnyyr1YqJ2O/WB5ta+o
         zQLqFPvfDmlV2Wh1EmQvyuwWQzPuFHAdauQ9JdGKTqNp19u8ca296sw0TA9z+gSvS9Eb
         hHVQ==
X-Forwarded-Encrypted: i=1; AL+hErG77qXn+7hdnhA28m2qfT4bakud39ukhbULrKrlVrY4qIYYUWDnA6E+JmBdr6sPNG94Rmae3NL06zE=@lists.infradead.org
X-Gm-Message-State: AB4q+uE+86OwhnZYOXWo638xg2DyCK6HBpS4Cc/CWXjBEkSNmyp8gTIM
	S9U5Tio+npqPuVBVPZzLTKCRCMILA7DjvM10vHIDNjqYRGp6Db+xg7AsxEve6NLiwYb3boNpTl7
	FoKThr5k5JE6kOEmB8datKK6PCbBfNSJEQ0RFXYlq1l6jWlTxF+lvz+WBot8vEsz4ww3D
X-Gm-Gg: AZFdTZcvLBTyRFl8OsXw8RHloq5sTQoimu0Hh/0y009p6XxLUxpq+pZJ4DKIQ/gr/tx
	ciBC9S8FbeiLv6TdKaiF3H+8EKh4voui5J/5MFlxiOkRpJQQAFHSaFFWS9LmlqP0ClI0uGRSksi
	Qz3WlzGN5a1Zs5f7ZwaNb53xl5fDYEuEALgn8iXxcW46rHYv4otdTzPMeHFFq/K6wrJY7WnUjxx
	FiektJxHBc8qxRY+jIG4rEVQzezBibNZD2iwnF4w4H0BbyftcLct4OHTChYKRi7NtO579vOw+bR
	csSrKb3qyMrM+6co/+WliDBL1WCchWeRJ6AgR+P2oRwh5c03MI6rMTOAojvFD/aLQrXqF+2vYUH
	CD+9ZGh9h0BbXaP6SCQwvPmZKgC9nuaeeCxZLDfhWc3ZCjNxj9gP2MqxzAUkOcOr5niY4ILfpkA
	fOpyInsg==
X-Received: by 2002:a05:6102:918:b0:7db:21f1:67bf with SMTP id ada2fe7eead31-7dd90891b50mr1806046137.17.1797861840142;
        Mon, 21 Dec 2026 06:04:00 -0800 (PST)
X-Received: by 2002:a05:6102:918:b0:7db:21f1:67bf with SMTP id ada2fe7eead31-7dd90891b50mr1805989137.17.1797861839691;
        Mon, 21 Dec 2026 06:03:59 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d077ef6f15sm939444a12.26.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:34 +0100
Subject: [PATCH v3 9/9] arm64: dts: qcom: eliza-evk: Add native HDMI
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-9-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3266;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=toSudAqPceXP/FrLYK9rMDL/o7I8z9+YmJ8HrDCGs0I=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHFNjUyh4ZizAj5UnbijbEZbEmXWM3XB7bDV
 u3zyAO+2BiJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxxQAKCRDBN2bmhouD
 17WzD/9jCNbAsjuajuA8LAZ/y49Z1ffMmW/Fr0DU9X/z6N2AE04RwEcvbSWBs6KI41xpaf0KtBS
 Qq+oLHo9rcIrkx09Jr1hVrRcWZGUa2BJS+9tVhZRbr80fL+mHncQzIIBm1ydCC8zDL4TMaq79R3
 zoSqlcpvDhRshQWql+SZsvCQ7Bpy+Yzli1VGbaSXqtPojC9rKynALXZ05wzCxBL7W7E3QX6KVfS
 vbiXd81s2RS0exRAG4x+NeOF2gb3YiGZezqrbPkMpgBcA0XMut2Y66vDDZF5++WsOLA1JMNMcK/
 W6Lm+7guHTsg4kgNncdEh5YwfOqkf5FuJ/gGIwfSoD8xyup4cUMyq91Eh+YuZo7q+opBHgv366L
 eYunSP3WR28sFnX3d9qFmmw6O/19GGNIiK0xZkO9fLSXKaBqCjHxpoaOT6fMVrTYVCTbKqPQtGu
 tF46taWOgjf/T1UZelSZ/dyKQsqwgrhYmeCy295/qE1+/uBF9uMARAtWrN9UXs645CHxyXbZbwT
 /hj0chElydCcakgFY8Zi75N6dK2IvvZCPXgiQ/AEMe6J9VjvVVz1bag1BggQffZL1H93wjqjDHj
 53wuupuYiAroZiuIMrx2xTX47l61IDBW1PYgIfP67S85kDRdPQ0AvQswOCvoiUF0tF5Sr+HFcnA
 RlydXyONIpXuuyQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfXzO1aakMyqr+v
 onK1SoZAeOWuZpVCWqJIWsQsCd7gnL12IeG4VvEnJ2tffve7T3Z8To5WSHRCWGMuiX5aPF+nH2+
 4T0BReLXVzTyQ0k+opqnJDGCfyPfVqpK/Sqa2yr9Fiemggu5/qCqwZU2fd8bygW+xq6p9dvotgO
 cjcS/k35rxQUsV6qQ6s+6g2wQGfoaTtc23S6990yjq429roWnuagAlZXqElsc7+sFJGAdl6H5ms
 6+AQiop2NPm6UOjfs6ZINQQlaiwJ6PJw06Y1nXOjJx91kpe6unf6XQxllCdjYKonhspS9tg666y
 HcmIQxd/tNHw7gn2J0WvInzDtdhpYGL2NEkxsOzT5u38KTFdDk1k580N59aQMdFg3VqGsoZhjF1
 IEzi2/qbUu6TrTrZzwc9JmIKb8lKeDiQtUae6gGb07973O8FfqXfRSTeFeBIpREGTHtNleVyFYd
 PMisgjTxf/WVZYP0zqg==
X-Proofpoint-GUID: 3QkSTczzGMfvyfNX-67QHTuE_WF1P3eW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX/IXT099eeqXc
 Y3a1TAe98rR9Eej/3F1zyBAd8xHjkIdW2mYW2BaVZ/DJQWdJzH9G8Oh9dv/zCGE9124saTjqcqY
 Y64gRosEqYH8f+RPoCc0j48iSfCwLlw=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b2931d1 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=zC-t_P1c5xh5SWU2YfsA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: 3QkSTczzGMfvyfNX-67QHTuE_WF1P3eW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_060402_694103_F6CDFF8F 
X-CRM114-Status: GOOD (  11.48  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Eliza EVK comes with two HDMI outputs: native eARC and via Lontium
DSI2HDMI converter.  Add the first one, with the 5V power supply.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi | 103 ++++++++++++++++++++++++++++++++
 1 file changed, 103 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
index 02e58a4bc91d..5807402147be 100644
--- a/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
@@ -27,6 +27,29 @@ key-volume-up {
 		};
 	};
 
+	hdmi_5p0_reg: regulator-hdmi-5v0 {
+		compatible = "regulator-fixed";
+		regulator-name = "hdmi_5p0";
+
+		regulator-min-microvolt = <5000000>;
+		regulator-max-microvolt = <5000000>;
+		gpio = <&tlmm 184 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		pinctrl-0 = <&hdmi_5p0_state>;
+		pinctrl-names = "default";
+	};
+
+	hdmi-0-connector {
+		compatible = "hdmi-connector";
+		type = "a";
+
+		port {
+			hdmi_0_connector_in: endpoint {
+				remote-endpoint = <&mdss_hdmi_out>;
+			};
+		};
+	};
+
 	pmic-glink {
 		compatible = "qcom,eliza-pmic-glink",
 			     "qcom,sm8550-pmic-glink",
@@ -249,6 +272,34 @@ &pon_resin {
 	status = "okay";
 };
 
+&mdss {
+	status = "okay";
+};
+
+&mdss_hdmi {
+	pinctrl-0 = <&hdmi_ddc_default>,
+		    <&hdmi_cec_active>,
+		    <&hdmi_hpd_active>;
+	pinctrl-1 = <&hdmi_ddc_default>,
+		    <&hdmi_cec_sleep>,
+		    <&hdmi_hpd_sleep>;
+	pinctrl-names = "default", "sleep";
+
+	core-vcc-supply = <&vreg_l2b>;
+	core-vdda-supply = <&vreg_l4b>;
+	vddio-supply = <&hdmi_5p0_reg>;
+
+	status = "okay";
+};
+
+&mdss_hdmi_out {
+	remote-endpoint = <&hdmi_0_connector_in>;
+};
+
+&mdss_hdmi_phy {
+	status = "okay";
+};
+
 &pm7550ba_eusb2_repeater {
 	vdd18-supply = <&vreg_l7b>;
 	vdd3-supply = <&vreg_l17b>;
@@ -323,6 +374,50 @@ right_spkr: speaker@0,1 {
 };
 
 &tlmm {
+	hdmi_ddc_default: hdmi-ddc-state {
+		hdmi-ddc-scl-pins {
+			pins = "gpio6";
+			function = "hdmi_ddc_scl";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+
+		hdmi-ddc-sda-pins {
+			pins = "gpio7";
+			function = "hdmi_ddc_sda";
+			drive-strength = <2>;
+			bias-pull-up;
+		};
+	};
+
+	hdmi_cec_active: hdmi-cec-active-state {
+		pins = "gpio46";
+		function = "hdmi_tx_cec";
+		drive-strength = <16>;
+		bias-pull-up;
+	};
+
+	hdmi_cec_sleep: hdmi-cec-sleep-state {
+		pins = "gpio46";
+		function = "hdmi_tx_cec";
+		drive-strength = <2>;
+		bias-pull-up;
+	};
+
+	hdmi_hpd_active: hdmi-hpd-active-state {
+		pins = "gpio47";
+		function = "hdmi_hot_plug";
+		drive-strength = <16>;
+		bias-pull-down;
+	};
+
+	hdmi_hpd_sleep: hdmi-hpd-sleep-state {
+		pins = "gpio47";
+		function = "hdmi_hot_plug";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
 	sd_cd: sd-cd-state {
 		pins = "gpio58";
 		function = "gpio";
@@ -342,6 +437,14 @@ spkr_2_sd_n_active: spkr-2-sd-n-active-state {
 		drive-strength = <16>;
 		bias-disable;
 	};
+
+	hdmi_5p0_state: hdmi-5p0-state {
+		pins = "gpio184";
+		function = "gpio";
+		drive-strength = <8>;
+		bias-disable;
+		output-low;
+	};
 };
 
 &pcie1 {

-- 
2.53.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
