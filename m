Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 673D7606A322
	for <linux-phy@archiver.kernel.org>; Fri,  4 Dec 2026 22:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZR+NJJ+C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVJ9Venj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4/oFvPADbsP8nkcO/+QIdwQlR7D3LQJWmerOXcUQD5A=; b=ZR+NJJ+CIZ8MfZsC/X7kzJbx3G
	TWC4bn2S/UL1tYdCpgNaeKOCGQPxkIcrafgLFahUmx+vYQxamq84vXbw+ap/yRIPoiSI4pViRMg1n
	WnFs/vzsBRHBX+dA1MZMzM7O+bm59GdVol9BVmBRIIY/gttrABs6JT7PgjBTMD8dnA078C/ZTP9r6
	Nn0w5gDnyLsz2ZX079g8C3P8uuF1bJqs3ffGWfmCquJd3RK4ZVKY8cEb1GPVq4SMXvr3PoQmX/6Xk
	tPWdpJ+wQ99zkiBnXQig1tAwcVMUJmx7w/MmJ+fMHXBPXTM4ilTO9ylIe/xwM3bXu5dKik4s3Kqj+
	WRlbnrMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbqJ-00000001g7u-0UY9;
	Fri, 04 Dec 2026 22:33:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZbqI-00000001g7Y-0GNT
	for linux-phy@lists.infradead.org;
	Fri, 04 Dec 2026 22:33:26 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7A6AF45F83;
	Fri,  4 Dec 2026 22:33:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBD3B1F0093B;
	Fri,  4 Dec 2026 22:33:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796423604;
	bh=KRTh9FgEKTMN4+xD26OqanYQY4y66AmmOXdswEsa9eM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hVJ9VenjjCfe1SUDAVdA0gLa4kebyh23p4OK2Vyb50TjPPHFHw76r4BsU7GAhgYio
	 HGFFSGtrcMcVjZMotCx90MSQeBuXlotcNpXNG4qHoIMTvw0DWuRuyYYd8q2y9gfC+m
	 iyt5PmYWqMh2BhNUhHmMTJ2Q0sVXmUsLR++4vGG1pmaXwDmHZH+y/YZLQSPivCCiBc
	 AsqKPIeHPD3yGqD+In224aJ50dE8hQJ2YXQvsQWjpSyal4VrmQ8gkFcc4ocD/85oHv
	 H89Yvz1SiEweH/6VEQOSCpSq/imzcWdm3d27glIq8e/fxyr1+HXkfmxN5PtqY/YtIe
	 5tknQ37yr+FZQ==
Message-ID: <sashiko-outbox-250761@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/6] dt-bindings: phy: Describe CS7542 PCIe SerDes
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: linux-pci@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261205-b4-cs7542-pcie-v4-2-6d0101b281b4@gmail.com>
References: <20261205-b4-cs7542-pcie-v4-0-6d0101b281b4@gmail.com>
 <20261205-b4-cs7542-pcie-v4-2-6d0101b281b4@gmail.com>
Date: Fri, 04 Dec 2026 22:33:22 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gZHQtYmluZGluZ3M6IHBoeTog
UENJZS1vbmx5IGNvbXBhdGlibGUgZm9yIHNoYXJlZCBQQ0llL1NBVEEKICBDUzc1NDIgU2VyRGVz
Ci0tCgpjb21taXQgYWIwZjVjOTQ1YmQwMDU1ZDllMTI2OWE2YTg3ZGQ4YWQ5ZWQ2NWNmNgpBdXRo
b3I6IEZpbCBEdW5za3kgPGZpbGlwcC5kdW5za3lAZ21haWwuY29tPgoKZHQtYmluZGluZ3M6IHBo
eTogRGVzY3JpYmUgQ1M3NTQyIFBDSWUgU2VyRGVzCgpUaGlzIGNvbW1pdCBhZGRzIGEgRGV2aWNl
IFRyZWUgYmluZGluZyBzY2hlbWEgZm9yIHRoZSBDb3J0aW5hIFN5c3RlbXMKQ1M3NTQyIFBDSWUg
U2VyRGVzIFBIWSwgZGVzY3JpYmluZyBpdHMgdGhyZWUgbGFuZSByZWdpc3RlciBibG9ja3MsIHNo
YXJlZApzdGF0dXMgcmVnaXN0ZXJzLCAyNCBNSHogcmVmZXJlbmNlIGNsb2NrLCBhbmQgZ2xvYmFs
IGNvbnRyb2wgc3lzY29uLgoKPiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVl
L2JpbmRpbmdzL3BoeS9jb3J0aW5hLGNzNzU0Mi1wY2llLXBoeS55YW1sIGIvRG9jdW1lbnRhdGlv
bi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9jb3J0aW5hLGNzNzU0Mi1wY2llLXBoeS55YW1sCj4g
bmV3IGZpbGUgbW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAwMDAwLi45Y2NkZTZlMDU0ZWM1
Cj4gLS0tIC9kZXYvbnVsbAo+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5n
cy9waHkvY29ydGluYSxjczc1NDItcGNpZS1waHkueWFtbAo+IEBAIC0wLDAgKzEsNjcgQEAKClsg
Li4uIF0KCj4gK2Rlc2NyaXB0aW9uOiB8Cj4gKyAgVGhyZWUgU25vdyBCdXNoIFNlckRlcyBsYW5l
cyBzaGFyZWQgYnkgUENJZSBhbmQgU0FUQS4gT25seSBQQ0llIG1vZGUKPiArICB3aXRoIGEgMjQg
TUh6IHJlZmVyZW5jZSBpcyBkZXNjcmliZWQuIFRoZSBQSFkgc3BlY2lmaWVyIGlzIHRoZSBsYW5l
Cj4gKyAgbnVtYmVyLCAwIHRocm91Z2ggMi4gVGhlIHN0YXR1cyByZXNvdXJjZSBjb250YWlucyB0
aGUgc2hhcmVkIFBIWQo+ICsgIHN0YXR1cyByZWdpc3RlcnMsIHdpdGggYSBzdHJpZGUgb2YgMHg4
MCBieXRlcyBwZXIgbGFuZS4KPiArCj4gK3Byb3BlcnRpZXM6Cj4gKyAgY29tcGF0aWJsZToKPiAr
ICAgIGNvbnN0OiBjb3J0aW5hLGNzNzU0Mi1wY2llLXBoeQoKW1NldmVyaXR5OiBMb3ddClNob3Vs
ZCB0aGUgY29tcGF0aWJsZSBzdHJpbmcgYW5kIGJpbmRpbmcgc2NvcGUgYmUgcHJvdG9jb2wtYWdu
b3N0aWMgcmF0aGVyCnRoYW4gY29ydGluYSxjczc1NDItcGNpZS1waHk/CgpUaGlzIG5vZGUgb3du
cyBhbGwgdGhyZWUgU25vdyBCdXNoIFNlckRlcyBsYW5lcyBzaGFyZWQgYnkgUENJZSBhbmQgU0FU
QSBhbmQKY29udHJvbHMgbGFuZSBtb2RlIHNlbGVjdGlvbiB2aWEgY29ydGluYSxnbG9iYWwtc3lz
Y29uLiAgUmVzdHJpY3RpbmcgdGhlCmJpbmRpbmcgdG8gUENJZSBtb2RlIHdpdGggYSAyNCBNSHog
cmVmZXJlbmNlIGRvY3VtZW50cyBjdXJyZW50IGRyaXZlcgpzdXBwb3J0IHJhdGhlciB0aGFuIHRo
ZSBoYXJkd2FyZSwgY29udHJhcnkgdG8gd3JpdGluZy1iaW5kaW5ncy5yc3QuCgpPbmNlIERUQnMg
c2hpcCB3aXRoIGNvcnRpbmEsY3M3NTQyLXBjaWUtcGh5LCBmdXR1cmUgU0FUQSBjb25zdW1lcnMg
d2lsbApoYXZlIHRvIHJlZmVyZW5jZSBhIFBDSWUtbmFtZWQgY29tcGF0aWJsZSBvciByZXF1aXJl
IGRlcHJlY2F0aW9uIGFuZApkdWFsLWNvbXBhdGlibGUgbWFpbnRlbmFuY2UuICBVc2luZyBhIHBy
b3RvY29sLWFnbm9zdGljIG5hbWUgc3VjaCBhcwpjb3J0aW5hLGNzNzU0Mi1zZXJkZXMgYXZvaWRz
IGJha2luZyBkcml2ZXIgbGltaXRzIGludG8gdGhlIERUIEFCSS4KCi0tIApTYXNoaWtvIEFJIHJl
dmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDUtYjQtY3M3NTQy
LXBjaWUtdjQtMC02ZDAxMDFiMjgxYjRAZ21haWwuY29tP3BhcnQ9MgoKLS0gCmxpbnV4LXBoeSBt
YWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
