Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CC060A2611
	for <linux-phy@archiver.kernel.org>; Mon, 14 Dec 2026 13:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o2x6Ntxn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hE+SfB8b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EiuNasze
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=brgW7bEqlUENTmKjsttnnueQxT2XoXtahZjQltt+EZc=; b=o2x6NtxnQ4/G4SSFNZxa6WfCZH
	lNSSzlPIdRAL/ODF6o7xNOwTCnnUG/7Zjd1OU+9jL5+G6MI61zLHHaBgkBP7iqpKQKaYdgY6GGT94
	iwu+zLsuiX3GNY2WgVPpJZAD1GxoAwGhAfRudCAycYZot3pSvC6TjywGU4ddx/mdJTFfvwoh+vcvZ
	8AjCzlasf3OQzEIzaahuXzB3msKF689Lbt0T8YOKNVvI1QFjA1HAl6/MARKFJZbjvlvN6IoKuLE80
	If0RLppNreyMMPMBRxKZmAgcPMN/yGyHMlH/2Jtnlpv8nk49OnQ2B/Chp5EEMTa1fgTjMs6iJlng/
	Q6bvZKyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6Ex-00000007hAw-13KL;
	Mon, 14 Dec 2026 13:37:19 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6Eu-00000007h9E-3e1W
	for linux-phy@lists.infradead.org;
	Mon, 14 Dec 2026 13:37:18 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHPf61995204
	for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 13:37:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vSWuwKWym5GLmk43Pu5+x+mP4trHf1e3/nZIzBsh2sU=; b=hE+SfB8baXr6/HD4
	gfP56Ftv4LcDOKqyJjUmkQy7+vqlgHwfQchss0fzsubdYaZmY9A3zTDUfvBFVQo0
	bhjE04I/16XfyRZ2zukoMejhfmxqZZ1R4xDL/m+Pq5pxz8/6bfYZUrWAyC0LeHCR
	nfAq2XQF3bI4sb12f5DDt7U5dWVJwCgCB2JzMLBF/43gjaFrP0qRYANY7lD0Fnkl
	16ijblBdg6faxv2yK3Ps9MFB8ypOSi0jnal0+inIo+q0Oczjgsc5t2bV+xjB++YR
	7eW+UOPzfGJYqNTMjn5d4/dEF9iibAyBzQK3aUq1ck5XnwkbJ05PrhzTozrCRvyl
	a3+2/Q==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcqw16xj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 13:37:16 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c97957d83bso73372e0c.0
        for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 05:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797255435; x=1797860235; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vSWuwKWym5GLmk43Pu5+x+mP4trHf1e3/nZIzBsh2sU=;
        b=EiuNaszey5c2TFGwQqEfKnG/ZwTsNV9JVAZqq+pHJvck4HVvRrEdFTA0Hmz/FQPHkx
         iwBzDczYpncEfkPgtnT80sCa9DCx22vMISDSYFwJWx2xL3uRfy6mOAkojsFdKJ+TbreY
         /f4ZHjlWS5OAO5fszAwxFiHZnKBgDlbTWnExIoRK4uQe1nWEHTBjao3bluyzIDCz9jZr
         JyVXEmVBWJp0wOwVnNot8t4b20dZKher9tzGrwhJkwaqdvdES7fm9TDx9Fsf3Hoyd988
         tzjyapcDl8YhukdfSG4XdyOWFD8GsoJX9g8vJqZESiMLM1sIMCZZ8MgJsPFjtFNG/QcY
         Toyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255435; x=1797860235;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vSWuwKWym5GLmk43Pu5+x+mP4trHf1e3/nZIzBsh2sU=;
        b=RBccvPT10TGYwLYzANMfKGEUC/1Pz6sj65saNGJG4V8OF+wXDOOK9x9flP8EgKp4WY
         1QbkyjSe3f3tRtoToRySnP6wizEnGsEBhyUlXlLgDJEUjvhjOxzyvlFTkzcM0QlpCCBP
         b63bN8WOprYPn5c0d7MQzgToydjhlS0TNrwLVDhzig+9EmK0Tdbo0WMJfcu0M+1IRP/5
         l8bfLCNsDFVbBoNkW6Rwi4uHgglIJeJuXiv49dKHqGSR3KD1iuN4VdZRrN8Kg5DnjUte
         aJjXFv+XfeSdLk+mkNhJQ1H5QOYkF3BL0JCtPlDjdZJrXQKn/VFfiBwtMKaRLXNjZ4XT
         GdIQ==
X-Forwarded-Encrypted: i=1; AL+hErEms/myLHVg0lJxIRQkkS/8YIJ429c6P2c4MPid1lcOZCLhI9S6k53wKWs5SPWfWWQ7iaowwMNlQC8=@lists.infradead.org
X-Gm-Message-State: AB4q+uE7IREGSN6fzkdDM+MGg8uVyGXZcGQ4LT/cvdJf1WM5LCqiGqHc
	SXrfOMsTh4CjSlqGems0ianEdDoIIYPxF1ct7dkTiFdJ4YX0bnwp5G0ffSPEx+Gemw10EOjakb4
	NjTNZrLqvWYLWoWOGaU5VvVSqxG6B6wJimaZPNN5CABjGOiGSHVunJLrmlSS400Iugd+b
X-Gm-Gg: AZFdTZfnasosTMLrjxZYb+sO563mnwU1ZlH5d3YoAtJi3qv68Yju/hDGE/ITjqVltJM
	NLX0ZuWzuNObjKapwfxWXWLdpTx/EU4/oYsj78c8AFwe7WcB6rTMkiNp8HtYEs0ecIkRxXGjPWo
	/8dbsEoiouDCwsAODL6eZ8u0gIr5AkDIpunV3lNmtcdlM22OQF9tdiajUdPGDYB5uESzI0ueSPG
	TJb5eek4+Zt7OoJsTs+Or2wapCdKWWrYd0YkYFGkeHShZIiP0UHilpSUdhvSXqAjbFk+Rp404TY
	RGY6i/LipcPGBruFguvvpjLfs0r3ikIGuC1kG9tNGn+1Zikd68qDyicg9RWoA2tmBIqZGjinYC5
	qk3/oQOuZ5jcdmUbwhUHb/hBQAzl5QW41j0q0Ew6ESLNInvJofFI2sM6uUeZnne2zEmKiaZw=
X-Received: by 2002:a05:6123:420c:20b0:5f0:3fbb:a905 with SMTP id 71dfb90a1353d-5f17ca23126mr2538197e0c.3.1797255435308;
        Mon, 14 Dec 2026 05:37:15 -0800 (PST)
X-Received: by 2002:a05:6123:420c:20b0:5f0:3fbb:a905 with SMTP id 71dfb90a1353d-5f17ca23126mr2538176e0c.3.1797255434860;
        Mon, 14 Dec 2026 05:37:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f82c4sm175988466b.64.2026.12.14.05.37.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:37:14 -0800 (PST)
Message-ID: <f3aed7aa-57bb-4f54-a795-3e877782fd3c@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:37:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/8] drm/msm/hdmi: Split PHY init from power up
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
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
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-3-844fad3d958d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-3-844fad3d958d@oss.qualcomm.com>
X-Proofpoint-GUID: 4CRmwUP40hFwsOHHIaoX7Cv7Dgg7RwO0
X-Authority-Analysis: v=2.4 cv=LvoHWXdc c=1 sm=1 tr=0 ts=6b1ff10c cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=31mwnNr-BUbX82TZ-F4A:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: 4CRmwUP40hFwsOHHIaoX7Cv7Dgg7RwO0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX6xSGRXvSq6rj
 h78djGGlgepphjYjz3gM8i+J1s8Lk/hZm45oW8zBGFE5NWVTGh6gQg5KhIvF7RBfsn7+ODZMxsu
 AZT6MHtT+95LS+sNWh7VSZi+X0xe8T3fZI7hdXtMgjEzdUzs8N8JLSXbniwnOwdq5foAhVSRxgk
 arrWKf06rSCIRNdycW52vasxYBwO4aBHmHg4ijFeXryC2C7HBwg6lFjjIX6vxi0NBV5rylmHLYE
 ftiGUXeEPXcsfuaI8CL4/AWIwjckjLqX4hxpJkW+F50sKZ/3zciE7IEs5aC41ysB76A/7D0vP16
 F/Ly7NJir9opZeWcNatFw9lwK4+F5dpAZtn+DJuzGjPZxM1818IygDcazc0m3NIai7T8YxLILIl
 KlQCuGskGyJ+ayn8BaVXPyYnTbuRgNrKhYWbmZDWyHfNhShw60ZaBvhq7UxmQd8QLr2tFsf56i/
 JHWblQ8Wr4E475xJQ6w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX/htRDGLuSx+N
 0e1gR5LrkQXxCkZrVLUy6OnS9W4QNuteUbkzeBc86HeftSvm5M/V1wDNWjMsy4/SU47Z20776HD
 PwdkqgoTHpU/DhfktYJi/eEycCTTnHk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 spamscore=0 lowpriorityscore=0
 impostorscore=0 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140053
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_053716_921237_A293EC74 
X-CRM114-Status: GOOD (  15.48  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/7/26 6:00 AM, Krzysztof Kozlowski wrote:
> Future Eliza SoC HDMI PHY and HDMI block require certain clock
> operations, like reparenting pixclok to HDMI PHY PLL, once PHY is
> initialized.  Similarly to what is happening on Qualcomm MSM DSI blocks
> since SM8750.
> 
> Rework and split the HDMI msm_hdmi_power_on() into smaller steps:
> 
> 1. Leave untouched logic related to runtime PM (power on the domain).
>    This is done only once, guarded by "if (hdmi->power_on) {" condition,
> 
> 2. During every msm_hdmi_bridge_atomic_pre_enable(), initialize the HDMI
>    PHY with new msm_hdmi_phy_init() as it was previously powered down.
>    Currently no-op for all the PHYs,
> 
> 3. Similarly, for every enable prepare and set rate of HDMI pixclock
>    (extp_clk).  This will also reparent the pixclock to HDMI PHY PLL
>    later and should happen after the HDMI PHY is initialized (point 2
>    above).
> 
> Commit should have no practical impact on existing devices.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

My LLM suggests the following diff to fix the unbalanced clk
disable after a failed enable:

--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
 	msm_hdmi_set_mode(hdmi, hdmi->hpd_enabled);
 
-	msm_hdmi_phy_powerdown(phy);
-	msm_hdmi_clk_unprepare(bridge);
-	msm_hdmi_phy_deinit(phy);
-
 	if (hdmi->power_on) {
 		hdmi->power_on = false;
+		msm_hdmi_phy_powerdown(phy);
+		msm_hdmi_clk_unprepare(bridge);
+		msm_hdmi_phy_deinit(phy);
+
 		if (hdmi->connector->display_info.is_hdmi)
 			msm_hdmi_audio_update(hdmi);
 		power_off(bridge);

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
