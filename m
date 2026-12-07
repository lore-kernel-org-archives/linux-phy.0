Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE011606A31F
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 05:01:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0mQ+E2Xw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hOJZGv8g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CmpDRsKp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=fd30YasGUyyKmmFBDzXJtwJeFoQKLWSdH5bNDJr1Sg8=; b=0mQ+E2XwNZakw1KSPr/yQDy0ZE
	l0tBpR3MswDoQJdhW54M1hj2nDZGfD0e9/D+KNwEtMrckuf8sK90WPRDUIYeMkXR/COqKjFO07w4t
	NFlQqyzcbXwtORaElGiv+e198UXid62RNU+n88cccTiCEjTylxABkZuYVHrFGTiqG89i3VMZDHVlh
	Es6sPB8pGUqHrstmBF2+hZ0pL88oCWPwP4yLhGuTaQdlfLeZfJ0sGbRwy6l7tFTexBF2x9EmelwMk
	zlbs2yTd9RqvPdfdyHyuQpBPw8R/9ALe4Ae3e1hKsetGkU18tPzchgZIR2qpmyAGzcGY1xsZ3ny2y
	YutfJ22w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQqg-00000004dUT-2feb;
	Mon, 07 Dec 2026 05:01:14 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaQqH-00000004dOr-3kie
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 05:00:57 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B746Mx33400139
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 05:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=2xamIuegJ/oOulIs97YshX
	YARi7V2vf2QyDXGAOx4xM=; b=hOJZGv8g8xK3oli+y7uUx4H8DuQf/MVZtCFkNQ
	Gijiisyt3Of0I/R3nDE29CD/T5vWIcoK9x3iszI6g/Szpsb1wmDCQphElhCg0ZRS
	ATwdj28nTFp6+oZUic7ayVWsZdkLA5JWvvZdk/AIc8StoMbFPsxHxf+x3Hc7Oksk
	HzPkQufgOa2m2eztmWywx0XxfVjee03dq0QaGNpaQXAZDlknNrn3tQ+Liq7pZAeE
	aJZ7t18II0PNZUSbTPoMT96GmML+Cyahh7l9nx6U17ljjA8aLyMLbCELtVeBk0qp
	+D1XkRA/63dxt9nHEzH5cudi27JmK4gbd6eilhaztpqGKvhA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh5men-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 05:00:49 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so2553092a91.3
        for <linux-phy@lists.infradead.org>; Sun, 06 Dec 2026 21:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796619648; x=1797224448; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2xamIuegJ/oOulIs97YshXYARi7V2vf2QyDXGAOx4xM=;
        b=CmpDRsKpSyxHHBqwnH3Iw/EnO8V44Ahn/0NgFXydwW3GS6IA7V3/LEPMefRhTPUYow
         ZFv2ElYIEIhyhJtqG3uccYByewKdHk3Js3fV5m8kcKoOqaSR+TcIFq6F/nlqmvOi8m+d
         FfjgyUEwiyhjtmYlx3Q9GxRo2HmHkb6LDVpAme+y8SkHn50L+U3C7pnXe2r2QSL2N6Iu
         AjfEq60J3LB/sTFrGSchYyXM3AlPRbP0FEupHiytA8K0t1vPZ42M1TO9LhajwY3OsUgI
         KlvLgM+cFk+xMped8UTA4iPiyTNlMHL6zKra4NfauBqApF/kceh7DN/5bW3a51NxaVpR
         dBQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619648; x=1797224448;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2xamIuegJ/oOulIs97YshXYARi7V2vf2QyDXGAOx4xM=;
        b=omfXf8XnJ55YbmfWrwd2a2rVUlk9jWYo3zvjImi0GkRBNsOtf3HssJejHa/Cvx9s6p
         sk9tjYZdSaB1n+XEWaEHtVpdNC3+govv1kq27zac5PVva+55P6hbc2t0Fxa4GHQXHGmc
         5mg6K2LTyNJBUquae9hGGc65WuRadUzrcrcWW0N2FPzx9cuFojOT0O2uJHocwH+n8qsP
         /QJuYsBn0uOwKt+DlMUAroxz83BdwxvtAbJZlYlw74PEWhMaD/ALPoGdogthHITXrmEl
         We5ym2AplbgIMwxQR0px2jznsZFRsv3CTpZrYimRE9JgiCwtEPeGwo93hPYxVue2Iajr
         UczQ==
X-Forwarded-Encrypted: i=1; AL+hErEu95KSGPuaxw8IO9V2uyjIcYr2DW325twGSMdyK65F00QEuBfeuorFMvOO3wvtgjYcGtpEXJXhNKM=@lists.infradead.org
X-Gm-Message-State: AB4q+uEtc9wDRjs+SZjAKV6IVhsMfeJC0C6AhKD0b1zuJhnDQ7HXkzzX
	Iu4jHun/gUR3JwBEWP3rGAmCOlh1wMlPj6SLKOWoz/fepyoGMXoKgPT36Rp7rCR4g+4/4pj9yVn
	lYi/GiS7uX3bj0OWVv0Df1+1Yw7ZCsjfHVrb4kkEmK6rBe2hRZwe0aYsZsaIEeC3kHtdV
X-Gm-Gg: AZFdTZfvt2uV4h8h+61DHu/55hZdlOyjkDDsqiwF7en1LlimeQRziJmzTL1E1ypq/O3
	bQRIEcccNhdSMbL44u3YB+1gcf0+9WyntA8Wkk9PENnR7UWUp+HUFGDnOSXurBJbCGL0rKNqiLo
	ZnX8+KGPNeSq3DFjX2PPPtlsrXiDa6Myi7qpq7YzFqmAzvxIhae8zOOHQCan2UeOsYB9StWVRFc
	0qPMLOwk72KuX20V0HO0MuOKPw2EIVdWzkNi3LtLfBz97cwDvkpPqhs165aWtAHOqgQDVl5gid1
	Hszr5OUvXbyoOrerKd0umLx55oV+6fg4BFK8f1DYLQn/fxekDCUHTa6E+MGbX8rUiYXJkgT5eMw
	shqnoFsCUTqsAmL7++7x27dC5O8brkK6plDI5FTZBNlo2DUqpeR1eI2wNKWqAuKte5922f3q7aR
	Weual7ifTQqpsPOJNGgf81KYhrcUMI
X-Received: by 2002:a17:90b:5624:b0:3ad:d29c:5e64 with SMTP id 98e67ed59e1d1-3b5e0651439mr8820445a91.65.1796619648212;
        Sun, 06 Dec 2026 21:00:48 -0800 (PST)
X-Received: by 2002:a17:90b:5624:b0:3ad:d29c:5e64 with SMTP id 98e67ed59e1d1-3b5e0651439mr8820400a91.65.1796619647673;
        Sun, 06 Dec 2026 21:00:47 -0800 (PST)
Received: from localhost (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6321a2ffdsm5306576a91.0.2026.12.06.21.00.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:00:35 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 0/8] drm/msm/hdmi: Add Eliza HDMI and HDMI PHY
Date: Mon, 07 Dec 2026 06:00:17 +0100
Message-Id: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Pyw6CMBBFf4V07RBaxRJX/odxUeggYyxIpxAf8
 d9tIe7cTHKSe+/JvAWjJ2RxyN7C40xMQx9BbTLRdKa/IJCNLFSh9kWldmC9A8cOOusI8EYvA/X
 WmrJtS12VUsTi3WNLj2X0dF6Zp/qKTUhLKdERh8E/F+ssU+4nqP4JZgkF7HW12yqtLUp9HJjzc
 TK3ZnAuj0ecP6vI4zjFJ8JqF7VhhBSicMh6fARIHqkKGRufLywwqCb+AAAA
X-Change-ID: 20260824-drm-msm-hdmi-eliza-b3da5ff57851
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2922;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=8ublTxAyuzLXrbLWX31Jfvm2kjhlCfDdkGvKuGfi6w8=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrFj1ojlWPztgYdz+lSumZBr8gChC7KUqHAdLxv
 qj7IHn66+yJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaxY9aAAKCRDBN2bmhouD
 1xOLD/4hjcJIIb9W+UgdRkgrRMSQ16OCmEJXP5TJYMnEXYjZN6xhZOiv3fX5gL2K5ztzLaxm5Gb
 OAxw9Bp9V6Uu76oK06CMpxUUwg0QRvPkPTx4ORoI94s/rLWl1U5vFJjlug8mzth5t5BDwAHtbof
 tcx5MLZ9m8RZ859tlC0862yaIdBLzH+jWsVY3jIBZy1WLLh1vDEbVv4bX3QOVDemFrmdHEMOHFy
 WR4saWJ4Q2iuZ41JpYInxndk1JtVDJPpZKJWrdSMXbzZta3c+FvzrSQ97yBNILznJYp43f64URN
 gpfMT4aMGaYGyvWjkWy2tGhDh6Zm9GEgpUv4QFqSLyUy7uRuRdmucnOD7jp759yTZtW45BDWCdJ
 GC7477I17dn7FhXYR5fd79ZnJQsOmrmjm+ZVoT02IVJykQzNU/A9TRZO6IBVjppOsnqDJZnhgGZ
 uX+qED7z7KL4jI/6QdDB9AgDmZQBznrjfMB/bjAV5YHHKHen3p+eFKcoOEW4hDibGzftK+lAxvK
 ZUj6bNJai/fp9TCS1vkT/bkHJy5gVqIyYS+Z8cRlLzqjwGNh07gE819qDIhO7mqfuknNHau2AeY
 TEXTMHyBGazqIXGY+Z54gRWXQ2Z2vCWBsSHgURx4u1XKeMFIS1AJV9RtlM5xBCueMXTdJ9NzOpT
 shtFHB6v13/OxjQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX0d11M6YcAm3P
 2kAw2+a/ZwZvgUAkj9MIF7bQPA0fj43yvWHTQ3jbYRhWbCWhkXaM19od5hEi/Xw/G1hvLdeV9XY
 qEhJwYkyNfhfk8kfA/ik/JJVYBKxCdvEltp9vHmcfo10IgaFxcbQAH47XuwLVpxXp5IKkmzQhBD
 g4DP1XOv2W8PEJIGMTqI34wF1HuscAdsEqgMk1Pv/V/AK9j1C5CW1ILkIJ9m8T5p4izeincItGD
 7VEhzmw3J4yP3tGi6yxvdeUKS2lkTXiu6zdj2wETn9wymYom0HXSPrzqwLmn4Ik+Zq6sB8N3Atb
 KldTuXGVX1paRIjCejXbEpD3aLZaayaWvQmFCjXTL6jNdzPw7hF6c1Rrjo6DAIShVCRIfTzGNwd
 8gYwoeFS0LjTXxFpHPWBaQBXGf/cxusJ1FJCEk4Ntunj69j/qA3vFekIh/q05fdd7Grym6vZUxg
 +WTxW5qv98uNZj3wkDQ==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b163d81 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=2F9TvbxiLr9xKynHWmIA:9
 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: SaUqpLheaKSdUPydzzqyFvRQXHb5uvqT
X-Proofpoint-GUID: SaUqpLheaKSdUPydzzqyFvRQXHb5uvqT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMSBTYWx0ZWRfX13eRaIytvd8A
 Eyf5JMMMKVkiPOmRKt3UqPRC1LABXHQdlRF3gTLvPI/J2mnPlPc1dHZzM0hZ8x2iluLAOXMceRJ
 B66bFCP2d6QA8mSoQ3ufTpg61OiBVUk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070011
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_210055_486417_5631285F 
X-CRM114-Status: GOOD (  11.38  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes in v2:
- Drop applied patches
- DT bindings: correct compatible in allOf (doubled vendor prefix)
- DT bindings: re-order properties, use generic node name for phy
- Implement review:
  - Handle runtime PM resume and enable failures, as well clock prepare failures
  - dev_pm_opp_set_opp(NULL) when unpreparing the display
  - Implement Sashiko review (see:
    https://lore.kernel.org/all/20260828141923.8E5F81F00A3A@smtp.kernel.org/)
- Handle different TMDS clock rates, including not-perfectly rounded
  174499999 Hz
- Several Snps phy driver changes after more debugging, including
  implementing proper recalc_rate() callback for PLL

- Link to v1: https://patch.msgid.link/20260828-drm-msm-hdmi-eliza-v1-0-67843277de17@oss.qualcomm.com

Best regards,
Krzysztof

---
Krzysztof Kozlowski (8):
      dt-bindings: display/msm: hdmi: Add Eliza HDMI TX
      dt-bindings: display/msm: eliza-hdmi-phy: Add Eliza HDMI PHY
      drm/msm/hdmi: Split PHY init from power up
      drm/msm/hdmi: Add support for PM OPP table
      drm/msm/hdmi: Add HDMI for Eliza SoC
      drm/msm/hdmi_phy_eliza: Add support for Synopsys-based HDMI phy on Eliza
      arm64: dts: qcom: eliza: Add HDMI display with HDMI PHY
      arm64: dts: qcom: eliza-evk: Add native HDMI

 .../devicetree/bindings/display/msm/hdmi.yaml      |  67 +-
 .../bindings/display/msm/qcom,eliza-mdss.yaml      |  96 ++-
 .../bindings/phy/qcom,eliza-hdmi-phy.yaml          |  71 ++
 arch/arm64/boot/dts/qcom/eliza-evk.dtsi            | 103 +++
 arch/arm64/boot/dts/qcom/eliza.dtsi                |  94 ++-
 drivers/gpu/drm/msm/Makefile                       |   1 +
 .../gpu/drm/msm/disp/dpu1/catalog/dpu_12_4_eliza.h |   8 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c  |  15 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h  |   3 +
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h        |   3 +
 drivers/gpu/drm/msm/hdmi/hdmi.c                    |  44 ++
 drivers/gpu/drm/msm/hdmi/hdmi.h                    |  27 +
 drivers/gpu/drm/msm/hdmi/hdmi_bridge.c             | 149 ++++-
 drivers/gpu/drm/msm/hdmi/hdmi_phy.c                |  28 +-
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8960.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8996.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8998.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8x60.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_8x74.c           |   1 +
 drivers/gpu/drm/msm/hdmi/hdmi_phy_eliza.c          | 740 +++++++++++++++++++++
 drivers/gpu/drm/msm/msm_drv.h                      |   5 +
 drivers/gpu/drm/msm/registers/display/hdmi.xml     | 140 ++++
 22 files changed, 1570 insertions(+), 29 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20260824-drm-msm-hdmi-eliza-b3da5ff57851

Best regards,
--  
Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
