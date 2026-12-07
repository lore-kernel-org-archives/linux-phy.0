Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CA8A606A31D
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 08:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=E5jF4dL4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mmaMErKP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Zmwz/90C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MBWNnJmDOpYk8l3aPy2w2Yxv/hf8Qer2ipTfdEeLvJg=; b=E5jF4dL4V8Y7EETPt3rFboFwd9
	PtW+yMoKBYkD1PXZYj6TDmltPsOfl0CxRCO+/g63qPV1YcyMYO3IxDc1W4vjmiE/FkjfDJ+5/gD0u
	SFNRR06I8RTgmL8uZlNjELZieBKwwzcPvtpMZBuKQ0EQMl+A56vTSzubOX54SETl+iBfYfDMgiP7e
	SF1A5YTdhGdCWN1m1qmq4mJh7agnOf2L9cX4f2uKmxDh/i3ctgfNycJqPTBOyiBZIS0afNqJ5JNL8
	YGHXZ+zXy/7je8OWFlr1mWl6DazyKQhx7SDrjviV0UzxYl8fAG1SM1pB65DcybRoc8BNfLOVT2hCs
	yBGcvHDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUGc-00000004yMs-3Vfi;
	Mon, 07 Dec 2026 08:40:14 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUGV-00000004yKm-2DHn
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 08:40:14 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jsaA1900631
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 08:40:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5w1VU1xFYTYgxk7WU9Pha+3IcATRQbnTCTk1DMM8GR4=; b=mmaMErKPnGKVWRyR
	uX7tUyObi1hckd+H8gtGOMH9NrLYvKbWxkBSjNAGVLI8yyzEnOzPNFrWO8K9DJB4
	uYQkPGI3A1raWBTmI/Lhk6dwjjRxrYZWHkTJpNJpFr0xt5na9c6RgL9IiQh2Z/SU
	wXmtBggCtpj2aVYBnMJrJYUxHCEcl8+MNvZY5Wte6Pa/3piU6XB/pCEseFzKQQPC
	0ScHQw/FwkqZ5PK5KddTdxPmaa4q2XzYCH7Q17d58MtmdT/5W+qHirLvEY1ZFkTg
	wqRvcyPksAqGz9kj7+6XTOn9JIT9YCu+43pltFserYBktvch/Of81lFF8LLBU+Rv
	Lu3PYQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0ruc2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 08:40:06 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e1b177df04so567212b3a.0
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 00:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796632806; x=1797237606; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5w1VU1xFYTYgxk7WU9Pha+3IcATRQbnTCTk1DMM8GR4=;
        b=Zmwz/90Cf3rmW9F+S1vZICFLC3PZMliKtAu7QG1KcS2oHURVbCZXVWHbh5BI194lQ5
         snqGKypw7pYLHjS86dqX26iso2T/MIyP7FgBgOKXwocSUeby3M1Em9AXrHR+QBKY4CzU
         hYRcmw/7JgPbAvK7HeDOuPeDXuPNP8zIn42F0RTuwD3bdY3ZbyOPtfdwBHueeHDhfVpM
         G794Oic1Y0RpssVLLavPeLCFi6EEn0YsIXgSSBAz3+iVlgGSRW52qA5whOOxASXtmDA8
         7GsIaoWQKuDj4Ob+5APvuBCWuiY6pXhxmyJ70HspLKvK8RcQK7KEb5KW+c5n+9v6URMb
         qtcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796632806; x=1797237606;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5w1VU1xFYTYgxk7WU9Pha+3IcATRQbnTCTk1DMM8GR4=;
        b=Ml3T4Rpk7OHThqYnPmWim+U2xNG2CIy7tsZd4LtL9MD0SJgc6ayfZF6syUU4xB/qrg
         8NDEbVlhTiQvDYSx0/GSU2t+RJ+R+VF38KsRZtlbqdFDPQ92bggh9sJSF8x1mVkc05T6
         PxVdr/VMMv0y1gRS/VN75d7AQL8wddFdFPZBBpeigmtqh4cIL839mvxAdsPitOqMr31z
         XHu43IvKBcyvVL4O6LBMrXz7nYTTrs78LjQ++Dyndp+jcj/cG8H8JhCHdKawGqcb9fJd
         3TX28YQkcKgJV5MDisREe+bl9evzJRplfcv6/fltuvIR06G065AS/Kn9Dav6pg0ESNMc
         mcbw==
X-Forwarded-Encrypted: i=1; AL+hErF21oGGQnXVlibexePlrDbS3ncLnWW2utD8XNsyAjg8PazsaAbNEAqS5bhyBBaUd1IAyhR+exW/NXQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z+kQ+/J7plGpcrxI+v40xl51R+EolEtYYaQsCFz/Kd12aOB91Vf
	iKlnThyh+fEnPMsJBJD0Fbc8liiDjl8W77JXGWKDhzPPpn6Xb3HWuH5gVsgguLOvx2HWe8NxhbW
	p9tG5G/TmOjaGHKI3SRpWZeuSggGbWi42KQ9Z7y8Mvg0+M+tV9Q9HEJ5jz+AFV2RNyp6ZXwQI+C
	eu
X-Gm-Gg: AZFdTZcsP7P4z8L0BPwKZ1/mB530bMYAQr5fEOfC6zKR3YARpCDYIjzp9AD0BQDyyTE
	9u+JmEx2/KYlUaXyv0vFg5bRu3BVGQJWN65c3VgxLGro6spyz8Eet04+bCgmFDwiI2TNvgbSxy2
	Lg3YZ8hprDGXfvmLUvZwFr5lzuPhLbej5mkjyKqxeOHoaii2zmw1yAgs7z3iU05ZvVWW5fzAYDH
	uWaLdO/u1Dtpiurp0gj016W8IliQP6f1aw2p8ByXAM1Bxpli41jkNb4MMidijjd16opA0BOyymW
	l+sHwcbX5Kcc0WsAMPXGSk3Xu5X51XNgLpVF14u7VgtkzSOMks5c8GsXGom7T7qp9tziGgB2rA/
	Zc3/RN6RDiV/+7qjsjcEJiSV8DOBJRzsMZ9kf5yNjytyFOaPrL36xUcTB9S85vOyOJBkk4/4x1g
	YV96c2PlR/333YChgSUus4rCuXhB3tg35wVw==
X-Received: by 2002:a05:6a00:189b:b0:8b5:c1f1:e94a with SMTP id d2e1a72fcca58-8de2e3dc402mr7752596b3a.48.1796632806229;
        Mon, 07 Dec 2026 00:40:06 -0800 (PST)
X-Received: by 2002:a05:6a00:189b:b0:8b5:c1f1:e94a with SMTP id d2e1a72fcca58-8de2e3dc402mr7752573b3a.48.1796632805701;
        Mon, 07 Dec 2026 00:40:05 -0800 (PST)
Received: from [192.168.2.85] (mx-ll-171.5.52-41.dynamic.3bb.co.th. [171.5.52.41])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1c8744120sm1169647b3a.28.2026.12.07.00.40.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:40:05 -0800 (PST)
Message-ID: <aac4cd33-3cb7-499f-bf50-1f2f989d48db@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 09:40:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/8] drm/msm/hdmi: Split PHY init from power up
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org,
        vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-3-844fad3d958d@oss.qualcomm.com>
 <sashiko-outbox-253352@kernel.org>
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-253352@kernel.org>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfXz1ThXROEqv0D
 J4myW4mxFKIoWXtKv+7ySfbcrZi7+wfVJCbhZVNqGepTaWF9YGL/iMjHsKVjWbcRYcyRzNTSrBd
 SwIFwVZFhcXERNqgtsVLKUR9c9ddbULqqZZ/YPH8gFAGt/3xvuX+3IbGeumWFtga0kuzCeq965Z
 SqnpBP8JNZ8FW2yNIyBh7xjF/4wWoEjWLk15WCMuLfEdt1vUcaUklHsbvMD/oHNBcmN6wQpdTU3
 tXgWLF5yuPqaETeD6UsBGVreOCJ07l2RfEw5F5vCSYtMqWYfQQqwRS8Kknooi7o4iUsb/xFMDjY
 62xolZwrPRBaiCZi/sgTqsyU54YDexZLc5AyMSB7gAJOidkz4TBDcCPLfCPfZYwvi8rUnqoNiZy
 KzhKz7lI/kDwDIKHVVYRuLubwuNVJL3jGTdxc+dCCYRMu/A7idAsKs7SEpCXEaJAuDOW5ZYZuqI
 VqroTqxUG5eP3NT4/5w==
X-Proofpoint-ORIG-GUID: hRdD9KBBw3He3cNNU_StACiiuyHysyMo
X-Proofpoint-GUID: hRdD9KBBw3He3cNNU_StACiiuyHysyMo
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b1670e6 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=xlTNmU7augWXnt7T9n0q3A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=bdjvBMNitCbdsxW9qTIA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNCBTYWx0ZWRfX6dJa+dXLoqan
 ekBPEFMuE9knWe/yWabQuYAoZp5jf8/XvIR+xDK+SG1QK087s3mZXvxbwK4BdNgG0uJ0XUeOx9h
 W1Bb+PLIpK8Wnw6ne2SoCNs4x8mien4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_004009_503409_766615C5 
X-CRM114-Status: GOOD (  25.57  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 07/12/2026 06:25, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [Medium] drm/msm/hdmi: unbalanced clk and PHY deinit in
>   atomic_post_disable()
> - [Medium] drm/msm/hdmi: incomplete audio teardown and power_off() order
>   on clk error
> - [Medium] drm/msm/hdmi: err_clk_prepare skips audio cleanup and
>   busy-waits 20ms
> - [Medium] drm/msm/hdmi: unlocked PHY/clk setup and error path race with
>   HPD
> --
> 
> commit 86892c34f188ad6af13ebd5d7874064d19bec8f3
> Author: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> drm/msm/hdmi: Split PHY init from power up
> 
> This commit separates runtime PM power-on from extp_clk preparation in
> the MSM HDMI bridge driver and adds init/deinit callbacks to struct
> hdmi_phy_cfg so PHY initialization can run before configuring pixel
> clocks.
> 
>> diff --git a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
>> index 49587927e8a56..760d4721b2015 100644
>> --- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
>> +++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
> 
> [ ... ]
> 
>> @@ -312,12 +321,33 @@ static void msm_hdmi_bridge_atomic_pre_enable(struct drm_bridge *bridge,
>>  
>>  	drm_atomic_helper_connector_hdmi_update_infoframes(connector, state);
>>  
>> -	msm_hdmi_phy_powerup(phy, hdmi->pixclock);
>> +	msm_hdmi_phy_init(phy, hdmi->pixclock);
>> +	/*
>> +	 * Re-parent clocks and set rates once phy is properly initialized.
>> +	 * OTOH, TX DATA on the phy should not be enabled before clocks are
>> +	 * configured.
>> +	 */
>> +	if (msm_hdmi_clk_prepare(bridge))
>> +		goto err_clk_prepare;
> 
> [Severity: Medium]
> Can msm_hdmi_phy_init() and msm_hdmi_clk_prepare() race with
> msm_hdmi_hpd_enable() now that they run outside hdmi->state_mutex?
> 
> Previously, clk_set_rate() and clk_prepare_enable() on hdmi->extp_clk
> ran inside msm_hdmi_power_on() under hdmi->state_mutex.  In a
> nonblocking atomic modeset commit, msm_hdmi_bridge_atomic_pre_enable()
> executes in commit_work without modeset locks, while
> drm_helper_probe_single_connector_modes() -> msm_hdmi_hpd_enable() can
> run concurrently:

Well, same was before - powerup() was called outside of lock, after
turning on the clocks, thus the exact same scenario could happen.

Logic is, I presume, that HPD should not come before power up. Same
here. No changes. I will re-order the code to match old style...

> 
> CPU0                                    CPU1
> msm_hdmi_bridge_atomic_pre_enable()
>   mutex_lock(&hdmi->state_mutex)
>   hdmi->power_on = true
>   mutex_unlock(&hdmi->state_mutex)
>   msm_hdmi_phy_init(phy, ...)
>                                         msm_hdmi_hpd_enable()
>                                           mutex_lock(&hdmi->state_mutex)
>   msm_hdmi_clk_prepare(bridge)
>                                           msm_hdmi_phy_reset(hdmi)
>                                             <-- PHY/PLL reset mid-setup
> 
> Because msm_hdmi_hpd_enable() asserts the PHY and PLL software reset for
> 100 ms, this can corrupt PHY/PLL configuration during bring-up.
> 
> Similarly, if msm_hdmi_hpd_disable() runs in this unlocked window before
> msm_hdmi_clk_prepare() fails, it observes hdmi->power_on == true and
> leaves REG_HDMI_CTRL enabled; err_clk_prepare then clears hdmi->power_on
> and drops runtime PM without calling msm_hdmi_set_mode(hdmi,
> hdmi->hpd_enabled), leaving REG_HDMI_CTRL enabled.
> 
>> +	msm_hdmi_phy_powerup(phy, hdmi->pixclock);
>>  	msm_hdmi_set_mode(hdmi, true);
>>  
>>  	if (hdmi->hdcp_ctrl)
>>  		msm_hdmi_hdcp_on(hdmi->hdcp_ctrl);
>> +
>> +	return;
>> +
>> +err_clk_prepare:
>> +	msm_hdmi_phy_deinit(phy);
>> +	mutex_lock(&hdmi->state_mutex);
>> +
>> +	if (hdmi->power_on) {
>> +		power_off(bridge);
>> +		hdmi->power_on = false;
>> +		msm_hdmi_phy_resource_disable(phy);
>> +	}
>> +	mutex_unlock(&hdmi->state_mutex);
>>  }
> 
> [Severity: Medium]
> Does err_clk_prepare leave HDMI audio enabled and call power_off()
> before clearing hdmi->power_on?
> 
> msm_hdmi_audio_update(hdmi) was already called earlier while
> hdmi->power_on was true, enabling the audio engine and audio FIFO
> interrupts.  Clearing hdmi->power_on = false here without calling
> msm_hdmi_audio_update(hdmi) also causes the subsequent
> msm_hdmi_bridge_atomic_post_disable() to skip audio teardown.
> 
> Calling power_off(bridge) before setting hdmi->power_on = false also
> leaves hdmi->power_on true while runtime PM is dropped, letting
> concurrent ALSA callbacks access powered-off registers.  Clearing
> hdmi->power_on and calling msm_hdmi_audio_update(hdmi) before
> power_off(bridge) would match msm_hdmi_bridge_atomic_post_disable()
> after 0499f0576e44 ("drm/msm/hdmi_bridge: Correct poweroff/audio cleanup
> order in post_disable").
> 
> [Severity: Medium]
> Is calling power_off(bridge) here necessary when neither
> msm_hdmi_phy_powerup() nor msm_hdmi_set_mode(hdmi, true) has run?
> 
> power_off() executes a 20 ms mdelay(16 + 4) busy-wait intended to wait
> for a final vblank before calling pm_runtime_put().  Before this patch,
> an extp_clk enable failure called pm_runtime_put() directly without
> busy-waiting under hdmi->state_mutex or enabling HDMI audio.

ack

> 
> [ ... ]
> 
>> @@ -337,6 +367,8 @@ static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
>>  	msm_hdmi_set_mode(hdmi, hdmi->hpd_enabled);
>>  
>>  	msm_hdmi_phy_powerdown(phy);
>> +	msm_hdmi_clk_unprepare(bridge);
>> +	msm_hdmi_phy_deinit(phy);
>>  
>>  	if (hdmi->power_on) {
>>  		hdmi->power_on = false;
> 
> [Severity: Medium]
> Can msm_hdmi_clk_unprepare() and msm_hdmi_phy_deinit() run unbalanced
> here when msm_hdmi_bridge_atomic_pre_enable() failed earlier?
> 
> Since atomic_pre_enable returns void, DRM core still calls
> msm_hdmi_bridge_atomic_post_disable() on teardown even if
> msm_hdmi_bridge_atomic_pre_enable() aborted in
> msm_hdmi_phy_resource_enable(), msm_hdmi_power_on(), or
> msm_hdmi_clk_prepare().  In those cases hdmi->power_on is false,
> hdmi->extp_clk was never enabled, and PHY resources are already disabled
> (with err_clk_prepare having already called msm_hdmi_phy_deinit()).
> 
> Running these calls outside if (hdmi->power_on) underflows
> hdmi->extp_clk with clk_disable_unprepare() warnings and invokes
> msm_hdmi_phy_deinit() on an unpowered PHY.  Moving
> msm_hdmi_phy_powerdown(), msm_hdmi_clk_unprepare(), and
> msm_hdmi_phy_deinit() inside if (hdmi->power_on) would keep teardown
> balanced.

pre-existing issue, actually

> 


Best regards,
Krzysztof

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
