Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46915606A336
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EVTgAHbN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X0c/UBiQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jeTSIrKJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TIhMlvyZ+pgkrtPczC81dZjfx7+e5fbTSBrQDcqV+uI=; b=EVTgAHbNG9xw8QlVK9WaCk0qOy
	AYQNe16S5uzxRbg2cscTeAa99fRZ617AwNamAn6SQR3UKuehpw5mgQ5wFfClycDUHoJBxEauwsj8h
	zQHx5ysoWOkND2q3bNrqWKliuWJcMv0VxpvhHLHw47CMCWkjbWxTNSl9lGnTzOuvZ/Xa/GHwqnYrd
	SEn0J0vzn2xjufPrMUyAyaoCnHFtWhB9+EwGHYlfIgKFiX6g090n2vVANe+JqMibwxYPIDg8Hg9Py
	MKKPD38P7kT/GaQ1ccw+JnamIZCr/ORPcDAJJ3CIDgWK8lV7P5dtYFHA7JLP0LchFAGFY0tqf+NDr
	BFuFRDEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXd4-0000000BPLt-05tP;
	Tue, 15 Dec 2026 18:52:02 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXd1-0000000BPKe-11yo
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:52:00 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwKLK1406962
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:51:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=; b=X0c/UBiQE8nnTlZw
	o95R3oQZgFPP5vjrKmfuCu619Pd99MxwHKV6YEYGmYoRB2Oc5Fnyra8l6Ivxo7cN
	29P9Mz2M5v2pCbohqj9ZD9pLTzTzPl2D1NbESZGk2GL1gPQep+NhUHxPhTCXvn4P
	miWT21LWfbeIFpf5NP0og0oyVXhTRXv0i20y1i5u7N1F6h3OL+m8vheaH+/6ZL6K
	vrrAWCOKz6/b55ofQOv7723XgpELoFMOMYpe5Ggb0pTzwQN0V+JSQIyPF2GwjY5u
	rkZpnmns/WKOOrgmLzUvDgWl1SbGmtAxiLuQ2YkHkcvUFBL12Kxsiq0aR7+u9xg1
	7iyQaw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0bdr8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:51:58 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536720195ebso20404261cf.1
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 10:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360718; x=1797965518; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=;
        b=jeTSIrKJI57IydULj5JPoPuN3Ly3ULEl9wjkY4IzhOC+IT46HC/Jq4EjiMFNOPABqo
         J9nrPIdVyfbM64GtVck7f0i59dtWMsFBhmLnbB6lYMgPV4GnMhNvQNATUbvMGp7YqD+S
         1dLRL6qhDSuLTX/cKj4IE9nr7pFQ62vDjHmOYD9qaPpTgaA4qrEKTcmECgbeq1LzYKjo
         eLdfk8Ats5BXUk5i2crWgtiQWvmwrwMLWrRgoKgyIhbx2u8TPGhXlb6QulyqFh8/LrzR
         Oflvlq1sc4LpBrjDShXD5jOgQVwoJzNgpAtXcLw9SbtdRK+qo2OHQZGMAd4Ou5F4PjzK
         qaWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360718; x=1797965518;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=;
        b=zjI06mLtHv2siT7CzrUaj4lwVzUV/cX7j+j/PEhlUOyrCdbObfcHuC6Sitgj237dFV
         z3tEsEhNSWnZMHBMPTREhqIuGtdRNNUVBL49pWhVHJDQddgc/ELiNyXdNQwBH/3lTGYk
         in2I3l3VR+uEpjh2eyu/LnNJsM0Uw7VFCC+S1PXb2kFFWDbfZC+r4/O4A9spkVvxRYB6
         2hwT6nWXTLZ3OcK0rSpgEG2Tov+rDX+FzKZuG7dbAxJu/JySqwiK27f2apCz5CXPH555
         HS1XIcs7YNwqIGtWW/g3x2cHR6TxIMW3Pl83Wtmlfnh28HrFLU7ayu5ttHECqe6vWqOZ
         qjBA==
X-Forwarded-Encrypted: i=1; AL+hErFpwdWrDyBTui2A9lELIoafcm7szQXtXkjeXC/t7sX/+Lm5ks6Kz3n8zJEreKyIeNd1C9o6Y2Hrwn8=@lists.infradead.org
X-Gm-Message-State: AB4q+uEU/PpgpNlAe9OSarOhuJoGTCBhCnhL8+O6cJEClFksNwjvJ9Ye
	TDMo8nVRwURAhq87Nrdh6F5fLI61Nst7Np505UMMXBZk0Iv9kphm7jzodiGSmTY7cI7B5I8MwzV
	QYayktCJAbrBqSjcxaYh96kyj/xiE+gwGiGyGj56/tOoxCCChNnpZkOvGp/HJPnBpJE2+
X-Gm-Gg: AZFdTZdMcLcMsY7FtLIbDNvAmCguedrZd5+KYbzsE7tTLKoSweivLXAJ+gDW5cRfA/I
	vxEJmAlSsNYSs9+q5pP/zcX4DynMYNbmRJHTUGKoZpijQDiVp5kPlbXkS/9j8HpIo8rFpxLFkiC
	FhCX0e+e8ZpzFxwhgWUDJD6wvi0SSHb2wVF+IgPXQF45eaxobkQcroJBcLRrIE3aZB+Sm4jJmlQ
	MiPdSWlRnc+chlSCTr3D2aU+TXn3Op6G5XAcLqYn6vOkhxBveV7kk1QXWVgTRS2ZSHenCY0OISd
	pfyi13ZOrmc8VG3V9iya/GQQAlb8kOBj598RQtLYViBKyU/ro9eBDqR21WrTsjPjsFTMVS4ZSwU
	Q6usiF5YwFIH2pSaHDO5VrIaE6IXN8vlmta2MRmnlYSTEGmNAfS35Tp5buJc5sgdPjg+NsUIdM2
	XX+V7CvtNSe98WWsgu4IWmRfEC3Yb8hLfLIfWLxMX2zGPa0C82xvZp08KtFvUFoxhTcWaW24zS
X-Received: by 2002:a05:622a:a10:b0:55f:bbc0:7d22 with SMTP id d75a77b69052e-5603dcfe130mr4801741cf.61.1797360717576;
        Tue, 15 Dec 2026 10:51:57 -0800 (PST)
X-Received: by 2002:a05:622a:a10:b0:55f:bbc0:7d22 with SMTP id d75a77b69052e-5603dcfe130mr4801271cf.61.1797360717104;
        Tue, 15 Dec 2026 10:51:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:43 +0200
Subject: [PATCH v2 6/8] ARM: dts: qcom: msm8974: attach the CX power domain
 to the GCC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb-hsic-v2-6-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1032;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=w2ar7sVX2fplDj3CVG0wRsoFIgwzNUFpbYWyRB/PA5U=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw+PL6v5zrijEbQGps+0bD9bG/Ojic13XC3H
 B9gR8JSq9uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPgAKCRCLPIo+Aiko
 1Sd9B/4haE1/JkLF0LHNv0EHjHSvd/NGyxwSQ63SjtkUqWgaRR52xlcQmG4argla0+zu7o8AKuK
 f+5Esb4hR+SF+Z/UkWXMgWzKcznW1E/NLOmEUYJqIcMO1h2MQREvzUfwGfp2yPHMXKFwGrWAGGM
 afl6xSgC0iAD/hZz9yDoddtWk5bAbJJCcUogXBoVy/3BgBgio3czD3TyjXGEK7qPas7EFB7btuM
 GYUwIJ/8Pv4r508mLXhjGv9XO5qv6Ivf/b+HPnmdDpXPu7YrL21ugKU5XMfAH3pw0sL9ZisQ49Q
 FXqnSQBP5JEhtpQoBe6Kykie1OPykMlcopJbMGj6CBsWe1uo
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfXwaeueuIxsJip
 oVvf/5LlflXMcuyQiFOcY4D7ICh4MK5J/qwpibv8l+l7laNO9IACZQFEEy3Pb9tfDvh079LsNUK
 PQGi49bE0iHj7amjUoM+7bnG9SsE3kiBX911AsND7mnEpeEAyGI5UI0fzFe9lP5rCsVZ0oAp4PL
 FH6sbVVWRwlltmrSk0AQ0BKapVTy05CWO6dmOiaaEGgASiiykQ6eSYVE0VeDk6Lb61Cbwj32ue6
 IGrFHOFDIqBxoEJCFGFVLokK96cUToOpwGnpujOLYBxuNhMUXAYyHraw+Qjsu6+DVmPb7v74sxX
 AkGDWmn4R4NBD6C7LWQM9IL/fHMkI/j8kPq5CSGYNd/ErXpVe5gXOhoMRaUDaE0ON/mVL+WcnaS
 8Shh9thxyTSCEyl0TyD6tsBc4PaCgTODfEuQ/PZrOEwkbYFCZHw1n9t+xM0SV7fHGcwtQDn4F8E
 a1EnLGPQYCwUJSN2y5A==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b218c4e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=EszvqpDiBnmCf9ad25UA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX2AIhw7zqXBHE
 GdahZN2UBt4yq84R9iubZjspHdNMMeoZOsRU4N67qYZ5cPZBjVKWCGbK8RaYhrjm3Z4DNZa+92B
 NcSPa5mQFnfzHl5ZA9cRJIb/HSDqU98=
X-Proofpoint-ORIG-GUID: MiLH20MnAUzOGHtrFNjEAn_47gBjcM4I
X-Proofpoint-GUID: MiLH20MnAUzOGHtrFNjEAn_47gBjcM4I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_105159_301879_09FA0BEB 
X-CRM114-Status: GOOD (  12.60  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GCC power domains (GDSCs) are supplied from the VDDCX rail, but
the GCC node carries no power-domain link, so consumer votes on the
GDSCs cannot be translated into VDDCX corner requests towards the RPM.

Attach the RPM VDDCX power domain to the GCC: the genpd hierarchy then
propagates the required performance state of any GDSC consumer up to
the rail.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index f427c92eebb0..4c7a46e92d13 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -1193,6 +1193,7 @@ gcc: clock-controller@fc400000 {
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;
 			reg = <0xfc400000 0x4000>;
+			power-domains = <&rpmpd MSM8974_VDDCX>;
 
 			clocks = <&rpmcc RPM_SMD_XO_CLK_SRC>,
 				 <&sleep_clk>;

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
