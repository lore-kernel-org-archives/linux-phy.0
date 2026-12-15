Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EEC606A32E
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WoHUQq5U;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJCbI8yu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1LolBIa40VucQajVUzwJzi13ZbRY02Oo26tGQudpb54=; b=WoHUQq5Uofhr14P4+4Drsd7V/z
	n1staO/Ngwz/m2L1vhKlUvj1qDixUJ+NgeHp/GfrzCQCysxOAybuJKS2pwDKugiyX/zTIAcdhBDFX
	U9alnjeGc7+9DxbSCVf7gdH2w/oK6v0j1yhnXDXD7KU4QBzO2BRqQ4dydSKAl5aVr23fW+p9cWFe4
	i/Ldir5UcTmxWxmWDoM0UpwUuHpbsolcuH6SLzRI3C/OcRxKheqTo2cmUtggKTPpP1VGueBzjY6us
	y3307s0bpv+/3fjpEqD9EK6fx321H2Jy/WhFFgdnS8hwoj57CtMWAthd+Iab2WoqNLxhS5PqFOmbN
	gAzhgr0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXji-0000000BPeh-0du3;
	Tue, 15 Dec 2026 18:58:54 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXjh-0000000BPea-2pu4
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:58:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 21E9E60D0E;
	Tue, 15 Dec 2026 18:58:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D1291F01565;
	Tue, 15 Dec 2026 18:58:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797361132;
	bh=vhe1kkV57XAWXf5+ZcS/7uyQOsusLLj1taLhoTbH/TQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IJCbI8yuqopI9vJBAUSEoCdCxsXTjNoGdi6lXrNEJqfdR2H1Ag4MbEPyRL+TS6cVk
	 q5j8JdVLY4TS3VLXjb4ogyM8u4xqSUzF1+jWmh45eCr8J6kzLvp9NW1umztLiShT0E
	 zKuol9oku39+uJ2TtoI+fT5tR1igN26OOlIQ7YM+l1jjc2QPXTpWVuTLDmzGi2L64+
	 dn2VAzIwxN0JBnv0ystlF0pQF/4kWyef/Ph4eRxUfIHfw30lmA4g7Mpvp5sx6mREpI
	 LQ+tEvtV9j/oUbg2wSBzmymK7qoda7agc4IQEr3P3D3G1LY45bj+XjYQqnrFOWC2DQ
	 qD9rHOuY6v+jA==
Message-ID: <sashiko-outbox-271295@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/8] dt-bindings: pinctrl: qcom,tlmm-common: allow
 functions on the HSIC pins
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb-hsic-v2-1-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
 <20261215-msm8974-usb-hsic-v2-1-f0ecf46d43bb@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 18:58:52 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IHBpbmN0
cmw6IG1pc3NpbmcgRml4ZXMgdHJhaWxlciBmb3IgSFNJQyBmdW5jdGlvbgogIHNjaGVtYSBmaXgK
LS0KCmNvbW1pdCBhMGIzNDk5MTE3YzYyNDgwY2ZiODg3ZGE2NjM3M2IwOTUyMTg5NzYzCkF1dGhv
cjogRG1pdHJ5IEJhcnlzaGtvdiA8ZG1pdHJ5LmJhcnlzaGtvdkBvc3MucXVhbGNvbW0uY29tPgoK
PiBkdC1iaW5kaW5nczogcGluY3RybDogcWNvbSx0bG1tLWNvbW1vbjogYWxsb3cgZnVuY3Rpb25z
IG9uIHRoZSBIU0lDIHBpbnMKPgo+IFRoZSBjb21tb24gVExNTSBzdGF0ZSBzY2hlbWEgcmVxdWly
ZXMgdGhlIGZ1bmN0aW9uIHByb3BlcnR5IGZvciBHUElPCj4gcGlucyBhbmQgZm9yYmlkcyBpdCBm
b3IgYWxsIHNwZWNpYWwgcGlucy4gVGhhdCBydWxlIGlzIHdyb25nIGZvciB0aGUKPiBNU004OTc0
IEhTSUMgcGFkczogdW5saWtlIHRoZSBTREMgcGFkcywgaHNpY19kYXRhIGFuZCBoc2ljX3N0cm9i
ZSBhcmUKPiBtdXhhYmxlIHBpbiBncm91cHMgKGJldHdlZW4gdGhlIGdwaW8gYW5kIGhzaWNfY3Rs
IGZ1bmN0aW9ucywgc2VlCj4gSFNJQ19QSU5HUk9VUCBpbiBwaW5jdHJsLW1zbTh4NzQuYyksIGFu
ZCB0aGUgbXNtODk3NCBzY2hlbWEgYWxyZWFkeQo+IGxpc3RzIGhzaWNfY3RsIGluIGl0cyBmdW5j
dGlvbiBlbnVtLiBBcyBhIHJlc3VsdCBhbnkgdmFsaWQgSFNJQwo+IHBpbmN0cmwgc3RhdGUgZmFp
bHMgdmFsaWRhdGlvbi4KPgo+IEV4dGVuZCB0aGUgZnVuY3Rpb24tcmVxdWlyZWQgY29uZGl0aW9u
YWwgdG8gY292ZXIgdGhlIEhTSUMgcGlucyBhbmQgYWRkCj4gdGhlIG5vdy1yZXF1aXJlZCBmdW5j
dGlvbiB0byB0aGUgbXNtODk3NCBleGFtcGxlLgo+Cj4gUmV2aWV3ZWQtYnk6IEtyenlzenRvZiBL
b3psb3dza2kgPGtyenlzenRvZi5rb3psb3dza2lAb3NzLnF1YWxjb21tLmNvbT4KPiBTaWduZWQt
b2ZmLWJ5OiBEbWl0cnkgQmFyeXNoa292IDxkbWl0cnkuYmFyeXNoa292QG9zcy5xdWFsY29tbS5j
b20+CgpbU2V2ZXJpdHk6IExvd10KVGhpcyBmaXhlcyB0aGUgb3Zlcmx5IHJlc3RyaWN0aXZlIF5n
cGlvIHBhdHRlcm4gdGhhdCBmb3JiYWRlIGZ1bmN0aW9uIG9uCk1TTTg5NzQgSFNJQyBwaW5zLiAg
U2hvdWxkIHRoaXMgaW5jbHVkZToKCiAgRml4ZXM6IDFiODg2NzJlN2ZkOSAoImR0LWJpbmRpbmdz
OiBwaW5jdHJsOiBxY29tLHRsbW0tY29tbW9uOiBhZGQgY29tbW9uIGNoZWNrIGZvciBmdW5jdGlv
biIpCgphbmQgb3B0aW9uYWxseSwgZm9yIHRoZSBNU004OTc0IGV4YW1wbGU6CgogIEZpeGVzOiA2
ZjNmZjE2ODk0NDggKCJkdC1iaW5kaW5nczogcGluY3RybDogcWNvbSxtc204OTc0OiBjb252ZXJ0
IHRvIGR0c2NoZW1hIikKCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28u
ZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMTUtbXNtODk3NC11c2ItaHNpYy12Mi0wLWYwZWNmNDZkNDNi
YkBvc3MucXVhbGNvbW0uY29tP3BhcnQ9MQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGlu
dXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
