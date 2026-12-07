Delivery-date: Mon, 07 Dec 2026 13:03:25 +0100
Received: from mx1.white.stw.pengutronix.de ([2a0a:edc0:0:b01:1d::107])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xaXRF-007HoA-2m
	for lore@lore.pengutronix.de;
	Mon, 07 Dec 2026 13:03:25 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id 3381B2022D4
	for <lore@pengutronix.de>; Mon, 07 Dec 2026 13:03:25 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=0T8bHlbw;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=X81F7JPL;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796645005;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=I8fX/f+a0vdfoHDHfYMtRCbgaKUyFhNt7ALu/2fXdgc=;
	b=Wd8H23VSTRlZaXzQnSfvkNTthDoGSHKMz2nV80Wrxe6dlzphRNl2k2iytQrY6Oar0lRVZW
	z1TGvqJ8CkTtF2vmxScjv4yJuYkDG84BBBEQ7biFRwFEkRY14zVXTfE4KPIrtJa6RwruYN
	tatgJwGUAzpGf9Iw9wLhyFo5GzkTAyxFX3HiuEY4qc3JIaGLMbplf1U7t2tkq1AOfke80A
	UMYOyc5Ajmi1k2XgVkNL+MxiUX7lPteH5uuvsowA7W+HQw9U39Z4xgX9OndS8lV234zFXE
	k/vAykSvGzZXs0EQHVOIzyAAIwUfmXfV5A7nj+U8s9A/87W1Faw5ejzXsCd7sw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796645005; a=rsa-sha256;
	cv=none;
	b=ckT7tYUIL0oHd/0N6NYcgr6DiXB23EhCJmIlh6KhlxyFg2pWlUd7AD8abMXWKfHn7e/4o5
	6gRYAtwfxC8wDNF/pcVWWGC4PAXftUii+UqEevV01AdXqCZPRxu/30kA86Yp3nfdp3z5Rh
	sCYOwRI/zPAREoI5NM17AGhdFihsyv0PjVnhG5H/f6fa3rJgVYQtgXnTcVuoidy/Pzcp54
	5ByW2YzFK8+4bsO5O1TZ/pvGMFFxU5jViyIzbrsRBjISUkL41Ab7ISvF9rpcQtApA+RqXD
	uImo6pmBMxQQWbFxLK5UYbXS/pBX1PdKfF2UhCtL23wodMycXbx3EzA4iygLVg==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=0T8bHlbw;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=X81F7JPL;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=I8fX/f+a0vdfoHDHfYMtRCbgaKUyFhNt7ALu/2fXdgc=; b=0T8bHlbwAO+76X
	Vx0Awaw6JBMs6P9L9pUWO1RAQCPOj/uxxn1yoqUdPjFkfVa+RfhTQti8HvZqxBWm/5fN18RgRO8qe
	PmfDjXYU8DsDk6OdWJ5YRk6HewF9kh7v2SouBsRtroWiFFeTQZQ2ekbUZLJrrWcw4WqqkXUOkAKc8
	YNGMOreRIG7DYOJKI/QuRqZkfhbOmWNYMmW407EAgDvljCJ41XucIaD+02H/pnv+VUPVzqCX+Q8tZ
	zW8B4A4aijVzcJZAeOC4rnJr1/nXF/J8NcHpJrYyUCT77p4WDZVJLuMLVNvWNGoKlCA3yz5BBfYVs
	RgIv9AMrKgUqML+TnfKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQF-00000005Urb-0roE;
	Mon, 07 Dec 2026 12:02:23 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaXQB-00000005UmI-1T7o
	for barebox@lists.infradead.org;
	Mon, 07 Dec 2026 12:02:20 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-48dee593f18so3464803f8f.3
        for <barebox@lists.infradead.org>; Mon, 07 Dec 2026 04:02:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796644937; x=1797249737; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I8fX/f+a0vdfoHDHfYMtRCbgaKUyFhNt7ALu/2fXdgc=;
        b=X81F7JPLx3ke4LbEQ2T96nx79KtYjeoz/WBUuZZDi+j/L04UwV420grLY0sq7Rop91
         dkML+I+W8H7uIL6onT9ezoAlSyFU6ZHjR1UIRiOFZcD2bXuif3L1Yxcr9SlS5e9F0HsT
         Yaz+TZuUrELqVlmHdmn1fcK0xcop9cN6/1+vWpa8hYxCjll8MsEPe06Z5LVKCH1bhcvp
         xPqJXO1m5FGP74e6QyXtZJ7vA9gS0023yKllYDlS6wxrkYuT19cmwt7q53Yvz10DRc9V
         l39CJYHbavU1wIRbDdLZ1sFvJewK94YV56k5DUqvJ7DGxAHGDXqtC2a85iFjb/ltet8I
         1Nug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644937; x=1797249737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I8fX/f+a0vdfoHDHfYMtRCbgaKUyFhNt7ALu/2fXdgc=;
        b=JWYKHgXIuQ16Mjg39bLsRoRf00nPjmPzPu04KeGlpY5SCBw76TTJDyQLjOncKuu3zA
         9gW7pHlZXa55w3iMCyII3ENNULYq9EQO8CTvbE00/pOQ1fx5uz7TsZQPPQRnoumh0Jn4
         Xs/I9yelDG2cUpxyWzTgzBN/47mX2W+SjvI1WGDDxVNntU2lXbqOCxo4R00YVrEmgQMq
         oJv88/SjDNW6KWNEtcL+H09FzeKAxiEf1RApGspdYlaZh8hD3PNl7j3TmMLE/za43V86
         aYVuZgv9AYdOUU79D6Fx8q3EJsuwrkjq8KLY7mVYIEZ52EMxXA90uHvqNYrmLof9sU8l
         gVPg==
X-Gm-Message-State: APuU4Z8Sz5Oa06+WZpgHKdSHql/HCvdndTow1csM3C28WyRcBdoxhtFA
	f8uCHRVGgAAn3PxJwz4dWlJMD6meauoreEKMxqywhd9kr5QrJz/YuChNEl1jLAJ5
X-Gm-Gg: AZFdTZd+7WwtleaQV7C6+a1t3LpZlGq0iB+wRn/GHseAYCnGAw8WktPHuX9yJvUEXhu
	zQ2MveesdcaGceHJaevaY0sEVz9goPTkwf8YQO+jYe40zBgZLHaO+h0AaxqhnWLghabp7gxDBTw
	Lnbkl5kQbTWHaMdd11ow0Rjj95TiCE3mkosj4UXTWVCBkTz7Uc+rnuXzCxjQRz7WDcAR3XU16IS
	+HjZm3cdIn/o5CjZQfQeNbZYwnlrpi/HkROn2xIPu/hE4u8SecLKfovTvcqd/AGI5MChrWFUa2p
	yUb0MT9LMydaQBX4SEefnHgP9zLFifDhORipBaLOv790w99HtpTCgnRgft8H6D0A4g/nIwwfZKD
	U5LfmgXXimzK8VxuQ4QRKn9nq8XMKbyriqAhhcJCVluIc4NH+cHHPdyi/TJvMIzOAPdWkDnK5JX
	FVJTbURpIaaVOAHx3b1U1T0O6kZr6G7OcWG1aZujsbC7HSu2TYRr8VnH/9knmtXzOcd7g5E6H/D
	CyLAqaXMUmv/fGKGUpyZrPAzXFHYtRiAxVYH0CqMdaYXqcpc/V+AlDb3E/BPTpB5Ndrunu4Ecw2
	fMKEa+kwj+lfAc7Nn8Ff1kKBiPhbx3/DMQ==
X-Received: by 2002:a05:600c:1da5:b0:4bb:76f6:d23a with SMTP id 5b1f17b1804b1-4bbeb8be73fmr232773765e9.21.1796644936759;
        Mon, 07 Dec 2026 04:02:16 -0800 (PST)
Received: from gentoo ([95.161.223.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc3aesm250637f8f.42.2026.12.07.04.02.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:02:16 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH 06/30] arch: x86: provide dma_alloc_writecombine()
Date: Mon,  7 Dec 2026 15:01:41 +0300
Message-ID: <20261207120205.1383217-7-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
References: <20261207120205.1383217-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_040219_421911_885441C0 
X-CRM114-Status: UNSURE (   8.93  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  x86 is cache coherent and therefore only provides dma_alloc_coherent().
    Video drivers such as stm.c and rockchip_drm_vop2.c call dma_alloc_writecombine()
    unconditionally. That works on ARM and sandbox [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:432 listed in]
                             [list.dnswl.org]
 -0.0 DMARC_PASS             DMARC pass policy
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Spamd-Result: default: False [-11.41 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_COUNT_THREE(0.00)[4];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::432:received];
	ARC_NA(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	FREEMAIL_FROM(0.00)[gmail.com];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	MID_RHS_MATCH_FROM(0.00)[];
	TAGGED_RCPT(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	RECEIVED_SPAMHAUS_PBL(0.00)[95.161.223.236:received];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	FORGED_SENDER_MAILLIST(0.00)[];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+]
X-Rspamd-Action: no action
X-Rspamd-Queue-Id: 3381B2022D4
X-Rspamd-Server: mx1
X-Stat-Signature: cnbf1x18kytdwwrjw3ee4qojjmzz7npz

x86 is cache coherent and therefore only provides dma_alloc_coherent().
Video drivers such as stm.c and rockchip_drm_vop2.c call
dma_alloc_writecombine() unconditionally. That works on ARM and sandbox
because their <asm/dma.h> maps it to dma_alloc_coherent(), but on x86
the symbol is undefined and only shows up at link time:

  ld: drivers/video/stm.o: in function `stmfb_activate_var':
  stm.c:(.text+0x1b8): undefined reference to `dma_alloc_writecombine'
  ld: rockchip_drm_vop2.o: in function `vop2_register_plane':
  rockchip_drm_vop2.c:(.text+0x509): undefined reference to
      `dma_alloc_writecombine'

Add the same one-line alias ARM and sandbox already use. Reachable with
ARCH=x86_64 randconfig, CONFIG_COMPILE_TEST=y, CONFIG_WERROR=y and
CONFIG_DRIVER_VIDEO_STM=y.

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/x86/include/asm/dma.h | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/x86/include/asm/dma.h b/arch/x86/include/asm/dma.h
index 53c08bb12f..11c528608f 100644
--- a/arch/x86/include/asm/dma.h
+++ b/arch/x86/include/asm/dma.h
@@ -29,6 +29,13 @@ static inline void *dma_alloc_coherent(struct device *dev,
 	return ret;
 }
 
+#define dma_alloc_writecombine dma_alloc_writecombine
+static inline void *dma_alloc_writecombine(struct device *dev,
+					   size_t size, dma_addr_t *dma_handle)
+{
+	return dma_alloc_coherent(dev, size, dma_handle);
+}
+
 #define dma_free_coherent dma_free_coherent
 static inline void dma_free_coherent(struct device *dev,
 				     void *mem, dma_addr_t dma_handle,
-- 
2.54.0



